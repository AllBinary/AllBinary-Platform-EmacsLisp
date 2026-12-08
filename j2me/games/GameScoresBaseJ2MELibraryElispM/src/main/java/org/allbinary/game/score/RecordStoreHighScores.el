;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.score

(defclass RecordStoreHighScores (HighScores)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_platformRecordIdUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_RECORD_ID :initform nil)
   (f_MAXHIGHSCORES :initform 0)
   (f_gameInfo :initform nil)
   (f_abeClientInformation :initform nil)
   (f_recordComparatorInterface :initform nil)))

(defvar RecordStoreHighScores.jcell_hashTable :jnone)
(defun RecordStoreHighScores.jstatic_hashTable ()
  (when (eq RecordStoreHighScores.jcell_hashTable :jnone) (setq RecordStoreHighScores.jcell_hashTable nil) (setq RecordStoreHighScores.jcell_hashTable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  RecordStoreHighScores.jcell_hashTable)
(defun RecordStoreHighScores.jset_hashTable (value) (setq RecordStoreHighScores.jcell_hashTable value))
(gv-define-simple-setter RecordStoreHighScores.jstatic_hashTable RecordStoreHighScores.jset_hashTable)

    
(defun RecordStoreHighScores.jnew_6 (l_abeClientInformation l_gameInfo l_name l_heading l_columnTwoHeading l_recordComparatorInterface)
  (let ((this (make-instance 'RecordStoreHighScores)))
    (RecordStoreHighScores.jinit_6 this l_abeClientInformation l_gameInfo l_name l_heading l_columnTwoHeading l_recordComparatorInterface)
    this))

(defun RecordStoreHighScores.jinit_6 (this l_abeClientInformation l_gameInfo l_name l_heading l_columnTwoHeading l_recordComparatorInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HighScores" 3 this l_name l_heading l_columnTwoHeading)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_platformRecordIdUtil) (PlatformRecordIdUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_RECORD_ID) "_HS")
    (setf (slot-value this 'f_MAXHIGHSCORES) 100)
    
    
     nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_gameInfo) l_gameInfo)
        (setf (JR.lexicalField this 'f_recordComparatorInterface) l_recordComparatorInterface)
        (jm_load_0 this)))
  this)

    
(defun RecordStoreHighScores.jm_getInstance_6 (l_abeClientInformation l_gameInfo l_highScoreName l_heading l_columnTwoHeading l_recordComparatorInterface)
  (let (l_highScoresCanBeNull l_highScores)
    (cl-block jreturn
        (setf l_highScoresCanBeNull (jm_get_1 (RecordStoreHighScores.jstatic_hashTable) l_highScoreName))
        (if (null l_highScoresCanBeNull)
            (progn
            (setf l_highScores (RecordStoreHighScores.jnew_6 l_abeClientInformation l_gameInfo l_highScoreName l_heading l_columnTwoHeading l_recordComparatorInterface))
            (jm_put_2 (RecordStoreHighScores.jstatic_hashTable) (jm_getName_0 l_highScores) l_highScores)
            (cl-return-from jreturn l_highScores)))
        (cl-return-from jreturn l_highScoresCanBeNull))))

    
(unless (fboundp 'jm_getRecordId_1) (cl-defgeneric jm_getRecordId_1 (this p1)))
(cl-defmethod jm_getRecordId_1 ((this RecordStoreHighScores) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRecordId_2 (JR.lexicalField this 'f_platformRecordIdUtil) l_abeClientInformation (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) (jm_getName_0 this)) (JR.lexicalField this 'f_RECORD_ID))))))))

    
(unless (fboundp 'jm_addHighScore_1) (cl-defgeneric jm_addHighScore_1 (this p1)))
(cl-defmethod jm_addHighScore_1 ((this RecordStoreHighScores) l_newHighScore)
  (if (or (and l_newHighScore (with-no-warnings (cl-next-method-p)) (cl-find-class 'HighScore) (not (JR.instanceOf l_newHighScore 'HighScore)))) (cl-call-next-method)
  (let (l_recordStore l_highScoreBytes l_recordId)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (StringMaker.jnew_0) "Adding HighScore: ") (jm_getScore_0 l_newHighScore))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD))
            (if (jm_isTooManyHighScores_0 this)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Removing Lowest Score" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD))
                (jm_removeLowestHighScore_0 this)))
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this (JR.lexicalField this 'f_abeClientInformation)) t))
            (setf l_highScoreBytes (jm_getAsBytes_0 l_newHighScore))
            (setf l_recordId (jm_addRecord_3 l_recordStore l_highScoreBytes 0 (length l_highScoreBytes)))
            (jm_load_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e)))
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (condition-case jcaught (progn
                (if (not (null l_recordStore))
                    (progn
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD))
                    (jm_closeRecordStore_0 l_recordStore)))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))))

    
(unless (fboundp 'jm_removeLowestHighScore_0) (cl-defgeneric jm_removeLowestHighScore_0 (this)))
(cl-defmethod jm_removeLowestHighScore_0 ((this RecordStoreHighScores))
  (let (l_recordStore l_recordEnum l_scoreComparator l_bestHighScore l_recordAsBytes l_byteArrayInputStream l_inputStream l_id l_name l_nextScore l_nextCurrentHighScore)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this (JR.lexicalField this 'f_abeClientInformation)) t))
            (setf l_recordEnum (jm_enumerateRecords_3 l_recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
            (setf l_scoreComparator (JR.lexicalField this 'f_recordComparatorInterface))
            (setf l_bestHighScore (HighScore.jnew_4 (JR.i32 (- 1)) "none" (GameInfo.jstatic_NONE) (jm_getBestScore_0 l_scoreComparator)))
            (setf l_recordAsBytes nil)
            (setf l_byteArrayInputStream nil)
            (setf l_inputStream nil)
            (cl-block jbreak (while (jm_hasNextElement_0 l_recordEnum)
                    (cl-block jcontinue
                (setf l_id (jm_nextRecordId_0 l_recordEnum))
                (setf l_recordAsBytes (jm_getRecord_2 (JR.lexicalField this 'f_tsUtil) l_recordStore l_id))
                (if (not (null l_recordAsBytes))
                    (progn
                    (setf l_byteArrayInputStream (ByteArrayInputStream.jnew_1 l_recordAsBytes))
                    (setf l_inputStream (DataInputStream.jnew_1 l_byteArrayInputStream))
                    (setf l_name (jm_readUTF_0 l_inputStream))
                    (setf l_nextScore (jm_readLong_0 l_inputStream))
                    (setf l_nextCurrentHighScore (HighScore.jnew_4 l_id l_name (GameInfo.jstatic_NONE) l_nextScore))
                    (if (= (jm_compare_2 (JR.lexicalField this 'f_recordComparatorInterface) (jm_getAsBytes_0 l_nextCurrentHighScore) (jm_getAsBytes_0 l_bestHighScore)) (RecordComparator.jstatic_FOLLOWS))
                        (progn
                        (setf l_bestHighScore l_nextCurrentHighScore))))))))
            (if (/= (jm_getId_0 l_bestHighScore) (JR.i32 (- 1)))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendlong_1 (jm_append_1 (StringMaker.jnew_0) "Removing Lowest HighScore: ") (jm_getScore_0 l_bestHighScore))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD))
                (jm_deleteRecord_1 l_recordStore (jm_getId_0 l_bestHighScore))))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeLowestHighScore" l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeLowestHighScore" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (condition-case jcaught (progn
                (if (not (null l_recordStore))
                    (progn
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this "removeLowestHighScore")
                    (jm_closeRecordStore_0 l_recordStore)))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removeLowestHighScore" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this RecordStoreHighScores))
  (let (l_recordStore l_recordEnum l_recordAsBytes l_byteArrayInputStream l_inputStream l_id l_name l_score l_newHighScore l_list l_size l_lastIndex l_highScore l_index)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this (JR.lexicalField this 'f_abeClientInformation)) t))
            (jm_setList_1 this (BasicArrayListD.jnew_0))
            (setf l_recordEnum (jm_enumerateRecords_3 l_recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
            (setf l_recordAsBytes nil)
            (setf l_byteArrayInputStream nil)
            (setf l_inputStream nil)
            (cl-block jbreak (while (jm_hasNextElement_0 l_recordEnum)
                    (cl-block jcontinue
                (setf l_id (jm_nextRecordId_0 l_recordEnum))
                (setf l_recordAsBytes (jm_getRecord_2 (JR.lexicalField this 'f_tsUtil) l_recordStore l_id))
                (if (not (null l_recordAsBytes))
                    (progn
                    (setf l_byteArrayInputStream (ByteArrayInputStream.jnew_1 l_recordAsBytes))
                    (setf l_inputStream (DataInputStream.jnew_1 l_byteArrayInputStream))
                    (condition-case jcaught (progn
                        (setf l_name (jm_readUTF_0 l_inputStream))
                        (setf l_score (jm_readLong_0 l_inputStream))
                        (setf l_newHighScore (HighScore.jnew_4 l_id l_name (GameInfo.jstatic_NONE) l_score))
                        (setf l_list (jm_getList_0 this))
                        (setf l_size (jm_size_0 l_list))
                        (setf l_lastIndex l_size)
                        (progn
                            (setf l_index 0)
                            (cl-block jbreak (while (< l_index l_size)
                                (cl-block jcontinue
                            (setf l_highScore (aref (slot-value l_list 'f_objectArray) l_index))
                            (if (= (jm_compare_2 (JR.lexicalField this 'f_recordComparatorInterface) (jm_getAsBytes_0 l_newHighScore) (jm_getAsBytes_0 l_highScore)) (RecordComparator.jstatic_PRECEDES))
                                (progn
                                (setf l_lastIndex l_index)
                                (cl-return-from jbreak))))
                                (setf l_index (JR.i32 (+ l_index 1))))))
                        (jm_addAt_2 l_list l_lastIndex l_newHighScore)) (error (cond
 ((JR.catchMatches jcaught (quote (EOFException ))) (let ((l_e (JR.caught jcaught)))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) "EOF" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e)
                        (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreNotFoundException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "No High Scores" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e)))
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UNKNOWN) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e)))
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UNKNOWN) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UNKNOWN) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (condition-case jcaught (progn
                (if (not (null l_recordStore))
                    (progn
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD))
                    (jm_closeRecordStore_0 l_recordStore)))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))

    
(unless (fboundp 'jm_isTooManyHighScores_0) (cl-defgeneric jm_isTooManyHighScores_0 (this)))
(cl-defmethod jm_isTooManyHighScores_0 ((this RecordStoreHighScores))
  (let ()
    (cl-block jreturn
        (if (and (not (null (jm_getList_0 this))) (< (jm_size_0 (jm_getList_0 this)) (JR.lexicalField this 'f_MAXHIGHSCORES)))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "HighScores RecordStore Max Reached: ") (JR.lexicalField this 'f_MAXHIGHSCORES))) this "isTooManyHighScores")
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_isBestScore_1) (cl-defgeneric jm_isBestScore_1 (this p1)))
(cl-defmethod jm_isBestScore_1 ((this RecordStoreHighScores) l_newHighScore)
  (if (or (and l_newHighScore (with-no-warnings (cl-next-method-p)) (cl-find-class 'HighScore) (not (JR.instanceOf l_newHighScore 'HighScore)))) (cl-call-next-method)
  (let (l_list l_size l_highScore l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (jm_isTooManyHighScores_0 this))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Slot Available for a High Score" this "isBestScore")
                (cl-return-from jreturn t))
                (progn
                (setf l_list (jm_getList_0 this))
                (setf l_size (jm_size_0 l_list))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_highScore (aref (slot-value l_list 'f_objectArray) l_index))
                    (if (= (jm_compare_2 (JR.lexicalField this 'f_recordComparatorInterface) (jm_getAsBytes_0 l_newHighScore) (jm_getAsBytes_0 l_highScore)) (RecordComparator.jstatic_FOLLOWS))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Obtained a High Score" this "isBestScore")
                        (cl-return-from jreturn t))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Not a High Score" this "isBestScore")
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this RecordStoreHighScores))
  (let (l_stringBuffer l_list l_size l_highScore l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote HighScores) (function jm_toString_0) this))
        (setf l_list (jm_getList_0 this))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_highScore (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_append_1 l_stringBuffer (jm_getScoreString_0 l_highScore))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA_SEP)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "RecordStoreHighScores" "HighScores")


(JR.classPackage "RecordStoreHighScores" "org.allbinary.game.score")

