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

(defclass HighScoreNamePersistanceSingleton (JObject)
  ((f_logUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_platformRecordIdUtil :initform nil)
   (f_RECORD_ID :initform nil)
   (f_name :initform nil)
   (f_nameBasicArrayList :initform nil)))

(defvar HighScoreNamePersistanceSingleton.jcell_SINGLETON :jnone)
(defun HighScoreNamePersistanceSingleton.jstatic_SINGLETON ()
  (when (eq HighScoreNamePersistanceSingleton.jcell_SINGLETON :jnone) (setq HighScoreNamePersistanceSingleton.jcell_SINGLETON nil) (setq HighScoreNamePersistanceSingleton.jcell_SINGLETON (HighScoreNamePersistanceSingleton.jnew_0)))
  HighScoreNamePersistanceSingleton.jcell_SINGLETON)
(defun HighScoreNamePersistanceSingleton.jset_SINGLETON (value) (setq HighScoreNamePersistanceSingleton.jcell_SINGLETON value))
(gv-define-simple-setter HighScoreNamePersistanceSingleton.jstatic_SINGLETON HighScoreNamePersistanceSingleton.jset_SINGLETON)

(defun HighScoreNamePersistanceSingleton.jnew_0 ()
  (let ((this (make-instance 'HighScoreNamePersistanceSingleton)))
    (HighScoreNamePersistanceSingleton.jinit_0 this)
    this))

(defun HighScoreNamePersistanceSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_platformRecordIdUtil) (PlatformRecordIdUtil.jm_getInstance_0))
    (setf (slot-value this 'f_RECORD_ID) "_SN")
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nameBasicArrayList) (BasicArrayListD.jnew_0))
  this)

    
(defun HighScoreNamePersistanceSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoreNamePersistanceSingleton.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this HighScoreNamePersistanceSingleton))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_deleteAll_2) (cl-defgeneric jm_deleteAll_2 (this p1 p2)))
(cl-defmethod jm_deleteAll_2 ((this HighScoreNamePersistanceSingleton) l_abeClientInformation l_gameInfo)
  (let (l_size l_integer l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_nameBasicArrayList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_integer (aref (slot-value (JR.lexicalField this 'f_nameBasicArrayList) 'f_objectArray) l_index))
            (jm_delete_3 this l_abeClientInformation l_gameInfo (jm_intValue_0 l_integer)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 this))))

    
(unless (fboundp 'jm_getRecordId_1) (cl-defgeneric jm_getRecordId_1 (this p1)))
(cl-defmethod jm_getRecordId_1 ((this HighScoreNamePersistanceSingleton) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRecordId_2 (JR.lexicalField this 'f_platformRecordIdUtil) l_abeClientInformation (JR.lexicalField this 'f_RECORD_ID))))))

    
(unless (fboundp 'jm_delete_3) (cl-defgeneric jm_delete_3 (this p1 p2 p3)))
(cl-defmethod jm_delete_3 ((this HighScoreNamePersistanceSingleton) l_abeClientInformation l_gameInfo l_deleteId)
  (let (l_recordStore)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Deleting: ") l_deleteId)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (jm_deleteRecord_1 l_recordStore l_deleteId)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_recordStore))
                (progn
                (PreLogUtil.jm_put_3 "Closing RecordStore" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))
                (jm_closeRecordStore_0 l_recordStore))))))))

    
(unless (fboundp 'jm_getIds_0) (cl-defgeneric jm_getIds_0 (this)))
(cl-defmethod jm_getIds_0 ((this HighScoreNamePersistanceSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nameBasicArrayList)))))

    
(unless (fboundp 'jm_load_2) (cl-defgeneric jm_load_2 (this p1 p2)))
(cl-defmethod jm_load_2 ((this HighScoreNamePersistanceSingleton) l_abeClientInformation l_gameInfo)
  (let (l_recordStore l_LOADING_ID l_recordEnum l_smallIntegerSingletonFactory l_recordAsBytes l_byteArrayInputStream l_inputStream l_id)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (progn
                (setf l_LOADING_ID "Loading id: ")
                (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
                (setf l_recordEnum (jm_enumerateRecords_3 l_recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
                (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
                (setf l_recordAsBytes nil)
                (setf l_byteArrayInputStream nil)
                (setf l_inputStream nil)
                (cl-block jbreak (while (jm_hasNextElement_0 l_recordEnum)
                        (cl-block jcontinue
                    (setf l_id (jm_nextRecordId_0 l_recordEnum))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) l_LOADING_ID) l_id)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD))
                    (setf l_recordAsBytes (jm_getRecord_2 (JR.lexicalField this 'f_tsUtil) l_recordStore l_id))
                    (setf l_byteArrayInputStream (ByteArrayInputStream.jnew_1 l_recordAsBytes))
                    (setf l_inputStream (DataInputStream.jnew_1 l_byteArrayInputStream))
                    (cl-block jbreak (while (> (jm_available_0 l_inputStream) 0)
                            (cl-block jcontinue
                        (setf (JR.lexicalField this 'f_name) (jm_readUTF_0 l_inputStream)))))
                    (jm_add_1 (JR.lexicalField this 'f_nameBasicArrayList) (jm_getAt_1 l_smallIntegerSingletonFactory l_id)))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_save_3 this l_abeClientInformation l_gameInfo (JR.lexicalField this 'f_name))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL)) (jm_getStackTrace_1 (ExceptionUtil.jm_getInstance_0) l_e))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD)))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (condition-case jcaught (progn
                (if (not (null l_recordStore))
                    (progn
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD))
                    (jm_closeRecordStore_0 l_recordStore)))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_save_3) (cl-defgeneric jm_save_3 (this p1 p2 p3)))
(cl-defmethod jm_save_3 ((this HighScoreNamePersistanceSingleton) l_abeClientInformation l_gameInfo l_name)
  (let (l_recordStore l_byteArrayOutputStream l_outputStream l_savedGameBytes)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Saving: ") l_name)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (setf l_byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (setf l_outputStream (DataOutputStream.jnew_1 l_byteArrayOutputStream))
            (jm_writeUTF_1 l_outputStream l_name)
            (setf l_savedGameBytes (jm_toByteArray_0 l_byteArrayOutputStream))
            (jm_addRecord_3 l_recordStore l_savedGameBytes 0 (length l_savedGameBytes))
            (setf (JR.lexicalField this 'f_name) l_name)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (condition-case jcaught (progn
                (if (not (null l_recordStore))
                    (progn
                    (PreLogUtil.jm_put_3 "Closing RecordStore" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
                    (jm_closeRecordStore_0 l_recordStore)))) (error (cond
 ((JR.catchMatches jcaught (quote (RecordStoreException ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))


(JR.classPackage "HighScoreNamePersistanceSingleton" "org.allbinary.game.score")

