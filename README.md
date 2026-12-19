# Домашнее задание к занятию «Организация сети»
Выполняю только в Яндекс Облако так как доступа к AWS у меня нет.</br>
С помощью [Терраформ](files/project/) создаём инфраструктуру в облаке.</br>
На рисунке 1 представлены виртуальные машины с их внешними и внутренними IP адресами.</br>

<img src="files/%D0%9C%D0%B0%D1%88%D0%B8%D0%BD%D1%8B.PNG" alt="Рисунок 1" width="auto" height="auto"></br>
Рисунок 1. Виртуальные машины.</br>
На риснуке 2 представлен список сетей, в котором есть созданная по заданию:

<img src="files/%D0%A1%D0%B5%D1%82%D0%B8.PNG" alt="Рисунок 2" width="auto" height="auto"></br>
Рисунок 2. Сети.</br>
На рисунке 3 представлен список подсетей, в который входят и созданные по заданию:

<img src="files/%D0%9F%D0%BE%D0%B4%D1%81%D0%B5%D1%82%D0%B8.PNG" alt="Рисунок 3" width="auto" height="auto"></br>
Рисунок 3. Подсети.</br>
На рисунке 4 представлена таблица маршрутизации:

<img src="files/%D0%A2%D0%B0%D0%B1%D0%BB%D0%B8%D1%86%D0%B0%20%D0%BC%D0%B0%D1%80%D1%88%D1%80%D1%83%D1%82%D0%B8%D0%B7%D0%B0%D1%86%D0%B8%D0%B8.png" alt="Рисунок 4" width="auto" height="auto"></br>
Рисунок 4. Таблица маршрутизации.</br>
На рисунке 5 предствалена группа безопасности, необходимая для выполнения задания:

<img src="files/%D0%93%D1%80%D1%83%D0%BF%D0%BF%D0%B0%20%D0%B1%D0%B5%D0%B7%D0%BE%D0%BF%D0%B0%D1%81%D0%BD%D0%BE%D1%81%D1%82%D0%B8%202.png" alt="Рисунок 5" width="auto" height="auto"></br>
Рисунок 5. Группа безопасности.</br>
Подключаемся по SSH к ВМ в приватной сети:
```
tankist@ubuntu:~$ ssh -i ~/.ssh/id_rsa -J tankist@51.250.64.50 tankist@192.168.20.29
The authenticity of host '51.250.64.50 (51.250.64.50)' can't be established.
ED25519 key fingerprint is SHA256:ho9zlavypvGwjhfXkrC5wyblTgCDGmejzYigEMHTF5c.
This key is not known by any other names
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '51.250.64.50' (ED25519) to the list of known hosts.
The authenticity of host '192.168.20.29 (<no hostip for proxy command>)' can't be established.
ED25519 key fingerprint is SHA256:DhtU7aZ7jI6v88esUfgcTbQooEToTsE8E5QKB9mfhNg.
This key is not known by any other names
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '192.168.20.29' (ED25519) to the list of known hosts.

Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-208-generic x86_64)
 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro
 System information as of Sat Dec 19 00:02:46 UTC 2026
  System load:  0.0               Processes:             98
  Usage of /:   20.3% of 9.04GB   Users logged in:       0
  Memory usage: 9%                IPv4 address for eth0: 192.168.20.29
  Swap usage:   0%
Expanded Security Maintenance for Applications is not enabled.
0 updates can be applied immediately.
Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status
The list of available updates is more than a week old.
To check for new updates run: sudo apt update
The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.
Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.
To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.
tankist@fhma00udq1e2ejm49srq:~$ curl ifconfig.me
84.201.172.165
tankist@fhma00udq1e2ejm49srq:~$ ip -br a
lo               UNKNOWN        127.0.0.1/8 ::1/128 
eth0             UP             192.168.20.29/24 metric 100 fe80::d20d:a0ff:fe03:cdd0/64
```
Проверка связи со стронним сайтом представлена на рисунке 6:

<img src="files/%D0%92%D1%8B%D1%85%D0%BE%D0%B4%20%D0%B2%20%D0%B8%D0%BD%D1%82%D0%B5%D1%80%D0%BD%D0%B5%D1%82.PNG" alt="Рисунок 6" width="auto" height="auto"></br>
Рисунок 6. Проверка выхода в интернет.</br>