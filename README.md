# DAF-Extractor Dockerized
A simple docker image that allows you to extract .daf files created by the Duplicator Wordpress plugin

## Dockerized Execution
First just build the image:
```bash
docker build -t daf-extractor .
```

Then run the container with the following in mind:
- In order for the created files to be accessible, we need to run the container as our user
- By default output will be written to `/app/extractions`, you can easily mount the folder of your choice to that location inside the container like `$(pwd)/extractions`
```bash
wpress_file="archive-test.daf"
docker run \
  --rm \
  --user $(id -u):$(id -g) \
  -v ${archive_full_path}:/tmp/${archive} \
  -v ${extraction_path}:/app/extractions \
  daf-extractor
```

For ease of use, you can also utilize our wrapper script
```bash
./wrapper-extract.sh archive-test.daf
```
