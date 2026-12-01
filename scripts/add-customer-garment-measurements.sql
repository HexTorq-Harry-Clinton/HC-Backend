-- Adds the Coat and Waistcoat measurement fields to existing installations.
-- Each field remains nullable so existing customer profiles are preserved.
DECLARE @columns TABLE (name SYSNAME);
INSERT INTO @columns (name) VALUES
  ('coat_length'), ('coat_shoulder'), ('coat_sleeve_length'),
  ('coat_chest'), ('coat_waist'), ('coat_hip'),
  ('coat_bicep'), ('coat_cuff_opening'), ('coat_across_back'),
  ('waistcoat_front_length'), ('waistcoat_back_length'), ('waistcoat_shoulder'),
  ('waistcoat_chest'), ('waistcoat_waist'), ('waistcoat_hip'),
  ('waistcoat_armhole'), ('waistcoat_neck_depth'), ('waistcoat_across_back');

DECLARE @name SYSNAME;
DECLARE measurement_cursor CURSOR LOCAL FAST_FORWARD FOR SELECT name FROM @columns;
OPEN measurement_cursor;
FETCH NEXT FROM measurement_cursor INTO @name;
WHILE @@FETCH_STATUS = 0
BEGIN
  IF COL_LENGTH('dbo.tbl_customer_measurements', @name) IS NULL
  BEGIN
    DECLARE @statement NVARCHAR(MAX) = N'ALTER TABLE dbo.tbl_customer_measurements ADD ' + QUOTENAME(@name) + N' VARCHAR(50) NULL;';
    EXEC sys.sp_executesql @statement;
  END
  FETCH NEXT FROM measurement_cursor INTO @name;
END
CLOSE measurement_cursor;
DEALLOCATE measurement_cursor;
