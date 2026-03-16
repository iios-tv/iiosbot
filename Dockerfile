FROM alpine:3

RUN apk update && \
	apk upgrade && \
	apk add bash python3 py3-pip

RUN python3 -m venv /venv

ADD . /venv/src

RUN /venv/bin/pip3 install -r /venv/src/requirements.txt
#RUN /venv/bin/pip3 install numpy spacy
#RUN /venv/bin/pip3 install nltk
#RUN /venv/bin/pip3 install twitchAPI

CMD [ "/venv/bin/python3", "/venv/src/enuf.py" ]
