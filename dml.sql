  SELECT a.archive_id,
         a.archive_path,
         a.archive_name,
         a.archive_size,
         e.entry_path,
         e.entry_name,
         e.uncompressed_size,
         e.compressed_size,
         e.ratio_percent,
         e.crc
    FROM myschema.archives a
         JOIN myschema.archive_entries e ON a.archive_id = e.archive_id
   WHERE     UPPER(a.archive_name) LIKE UPPER('%%')
         /*
         AND UPPER(e.entry_name) NOT LIKE '%.JP%G'
         AND UPPER(e.entry_name) NOT LIKE '%.PNG'
         AND UPPER(e.entry_name) NOT LIKE '%.NEF'
         AND UPPER(e.entry_name) NOT LIKE '%.PDF'
         AND UPPER(e.entry_name) NOT LIKE '%.TIF%'
         AND e.uncompressed_size > 1 * 1024 * 1024
         */
ORDER BY archive_path nulls first,
         archive_name,
         entry_path nulls first,
         entry_name;
