select msg_id,CASE
    WHEN content IS NULL THEN NULL
    WHEN content = '' THEN 1
    ELSE ARRAY_LENGTH(STRING_TO_ARRAY(TRIM(content), ' '), 1)
END AS word_count
from chat_msgs
