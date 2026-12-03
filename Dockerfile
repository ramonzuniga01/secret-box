FROM python:3.12-slim

WORKDIR /box

# only the program, the hints and files that are already locked
COPY box.py hints.txt ./
COPY locks/ ./locks/

# do not run as root
USER nobody

CMD ["python3", "box.py"]
