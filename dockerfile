RUN python3 -m zipfile -e jeanful-publish.zip .
RUN python3 -c "import glob, zipfile; zipfile.ZipFile(sorted(glob.glob('jeanful-publish*.zip'))[-1]).extractall('.')"
