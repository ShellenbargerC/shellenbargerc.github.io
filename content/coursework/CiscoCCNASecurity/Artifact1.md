
# Portfolio Artifact 1 - Data To Decision Playbook

## Intended Reader and analyst question my procedure helps answer. 
- This procedure is intended for a new security analyst reviewing a login alert containing suspicious login attempts. 
- The question that my procedure helps to answer is which accounts had failed sign-in attempts during the alert window. 

##  Include a table with authentication, endpoint, and network/cloud source examples. For each, identify useful information and one limitation.
| Source | Useful Information | One limitation |
| --- | --- | ---
| Azure Sign In Logs (4.2 through the looking glass)       | Log shows a failed sign in with the reason being either the username or password being invalid. It also showed when the attempt happened along with recording the account that was used.                   | Without more information such as ip address that the attempt originated from its hard to say whether this was the user, or an attempt from someone trying to maliciously gain access  to the account. Even with info like IP its hard to eliminate an attempt having been made from someone in the same location or on the same network                |
| Symantec antivirus records  on windows (4.3 Infected)                         | When Symantec flags a file it shows details such as the file name, the time that it was detected, and what computer it was detected on. This can allow you to see whether any files were flagged around the time of a suspicious login.                                                                                                                   | While this may show whether or not a file was flagged around the time that a suspicious login took place, a file alone being flagged cant tell you why a sign in failed or which account tried to login.                                                                                                                                                                                                                                                                                                                                                                           |
| AWS CloudTrail logs (4.1 Evidence in the cloud)                                                                              | If someone tries to change who can access files stored in Amazon S3, CloudTrail will show you which account was responsible for attempting to make the change to permissions. This can help you identify what was being done in AWS around the time of a suspected suspicious login attempt.                                                                                                                                                                                                                                                                                                                                                          | The log does show which  user within AWS was responsible for attempting to make the change, but you would need to check whether there was an approved change request for the files, assuming that is something your organization or company does.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |

## Write an ordered procedure
- Determine which acconts had failed sign in attempts during the time window covered by the alert
- Enter splunk and set the time period and time zone for logs you want to view to the same as the alert's
- Use the following command to view Azure sign in logs: sourcetype="ms:aad:signin"
- Look through the events shown within the log and identify the account name, timestamp, and sign in result (success or failure) for all of the attempts. 
- Add loginStatus="Failure" to the search this way it will only display failed sign in attempts during the same time window. Leave the account name in the search blank so that you can see whether more than one account had failed login attempts.
- Add "| stats count by user" to the end of the search. This groups the failed attempts by account name and shows how many times each account tried.
- Write down which search you completed, start and end times, the time zone, and the number of times each account failed to login. Include things the log doesnt make clear, such as whether it was an incorrectly typed username or if it was the password.
- Go back to the original sign in search that you used and look at the events listed for an account that had a failed attempt. If the failed attempt was followed by a successful one then record the timestamp to check if the owner of the account remembers it happening.
- If the owner reports that the sign in is not something that they recognize, then pass the alert on to another analyst. 
- When passing off the report to another analyst, ensure that you include the account name, the related events with their timestamps, and what still needs to be checked. 


## Add one original illustrative example
Invented Training Data
- A fictional login alert covering a time spanning from 08:00 to 08:10 Eastern Standard Time. The following record is made up. 

| Time (EST) | Account |  Result Of Sign In Attempt| 
| --- | --- | ---
| 08:03           | laptop1        | Failure                            |
| 08:04                | laptop1        | Success                            |
| 08:08                     | desktop1        | Failure                            |
| 08:09                          | desktop1        | Failure                            |

Both narrow and broad filtering when searching results within logs can be helpful in their own respective cases and scenarios. In this scenario if you were to use a narrow filter and look only at failed login attempts, you may initially be more suspicious of the failed login attempt from laptop1 along with desktop1. However when using a more broad filter that shows successfull attempts as well, you can see that the user on laptop1 likely forgot their password or typed it wrong, then succeeded in logging in normally the second time. While the login during the time frame for desktop1 shows repeated failed attempts. Another issue with the narrow scope of this test is the time, due to only looking at the time marked by the alert, we dont know if desktop1 succesfully logged in after the time period that the alert happened as well. 

##  Include a small original table or diagram and cite the vendor learning/documentation that informed your method.
table included in above example

Sources for the procedure
- Cisco Netacad Activity 4.2 Data And Tools For Defense Analysts
- Splunk explains how to group and count events

