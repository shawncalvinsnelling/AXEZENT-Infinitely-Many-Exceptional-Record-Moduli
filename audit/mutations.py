"""Exercise the independent census against changes to each CSV column."""
from pathlib import Path
from tempfile import TemporaryDirectory
import check

original = (check.ROOT/'counts.csv').read_text()
with TemporaryDirectory() as tmp:
    check.ROOT = Path(tmp)
    for fake in ('29,1,7','29,7,8','30,7,7'):
        (check.ROOT/'counts.csv').write_text(original.replace('29,7,7\n',fake+'\n'))
        try:
            check.main()
        except ValueError as exc:
            if exc.args != (29,):
                raise
            print('Rejected',fake)
        else:
            raise ValueError('silent acceptance of '+fake)
