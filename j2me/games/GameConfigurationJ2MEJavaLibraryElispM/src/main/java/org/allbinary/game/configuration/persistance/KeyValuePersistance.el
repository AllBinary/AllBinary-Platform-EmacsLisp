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
;;;; package org.allbinary.game.configuration.persistance

(defclass KeyValuePersistance (BasicPersitance)
  ((f_tsUtil :initform nil)))

    
(defun KeyValuePersistance.jnew_1 (l_recordId)
  (let ((this (make-instance 'KeyValuePersistance)))
    (KeyValuePersistance.jinit_1 this l_recordId)
    this))

(defun KeyValuePersistance.jinit_1 (this l_recordId)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicPersitance" 1 this l_recordId)
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_loadAll_1) (cl-defgeneric jm_loadAll_1 (this p1)))
(cl-defmethod jm_loadAll_1 ((this KeyValuePersistance) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_loadAllSize_2 this l_abeClientInformation 1))))

    
(unless (fboundp 'jm_loadAllSize_2) (cl-defgeneric jm_loadAllSize_2 (this p1 p2)))
(cl-defmethod jm_loadAllSize_2 ((this KeyValuePersistance) l_abeClientInformation l_size)
  (let (l_recordStore l_recordEnum l_hashtable l_name l_value l_smallIntegerSingletonFactory l_stringBuffer l_recordAsBytes l_byteArrayInputStream l_inputStream l_id l_index)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (setf l_recordEnum (jm_enumerateRecords_3 l_recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
            (setf l_hashtable nil)
            (setf l_name nil)
            (setf l_value nil)
            (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_recordAsBytes nil)
            (setf l_byteArrayInputStream nil)
            (setf l_inputStream nil)
            (cl-block jbreak (while (jm_hasNextElement_0 l_recordEnum)
                    (cl-block jcontinue
                (setf l_id (jm_nextRecordId_0 l_recordEnum))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOADING_ID)) l_id)) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
                (setf l_recordAsBytes (jm_getRecord_2 (JR.lexicalField this 'f_tsUtil) l_recordStore l_id))
                (if (not (null l_recordAsBytes))
                    (progn
                    (setf l_byteArrayInputStream (ByteArrayInputStream.jnew_1 l_recordAsBytes))
                    (setf l_inputStream (DataInputStream.jnew_1 l_byteArrayInputStream))
                    (setf l_hashtable (ABHashtable.jnew_0))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index l_size)
                            (cl-block jcontinue
                        (setf l_name (jm_readUTF_0 l_inputStream))
                        (jm_readUTF_0 l_inputStream)
                        (setf l_value (jm_readUTF_0 l_inputStream))
                        (jm_put_2 l_hashtable l_name l_value))
                            (setf l_index (JR.i32 (+ l_index 1))))))
                    (jm_add_1 (JR.lexicalField this 'f_valueList) l_hashtable)
                    (jm_add_1 (JR.lexicalField this 'f_idList) (jm_getAt_1 l_smallIntegerSingletonFactory l_id)))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_recordStore))
                (progn
                (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_CLOSING_RECORDSTORE) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
                (jm_closeRecordStore_0 l_recordStore))))))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this KeyValuePersistance) l_abeClientInformation l_hashtable)
  (let (l_recordStore l_byteArrayOutputStream l_outputStream l_value l_commonSeps l_objectArray l_anyType l_size l_index l_tsUtil l_savedGameBytes)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_SAVING)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_hashtable))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (setf l_byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (setf l_outputStream (DataOutputStream.jnew_1 l_byteArrayOutputStream))
            (setf l_value nil)
            (setf l_commonSeps (CommonSeps.jm_getInstance_0))
            (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
            (setf l_anyType nil)
            (setf l_size (length l_objectArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_writeUTF_1 l_outputStream (aref l_objectArray l_index))
                (jm_writeUTF_1 l_outputStream (slot-value l_commonSeps 'f_EQUALS))
                (setf l_anyType (aref l_objectArray l_index))
                (setf l_value (jm_get_1 l_hashtable l_anyType))
                (jm_writeUTF_1 l_outputStream l_value))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_tsUtil (TsUtil.jm_getInstance_0))
            (setf l_savedGameBytes (jm_getByteArray_1 l_tsUtil (jm_toString_0 l_byteArrayOutputStream)))
            (jm_addRecord_3 l_recordStore l_savedGameBytes 0 (length l_savedGameBytes))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_recordStore))
                (progn
                (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_CLOSING_RECORDSTORE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
                (jm_closeRecordStore_0 l_recordStore))))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this KeyValuePersistance) l_index)
  (let (l_hashtable)
    (cl-block jreturn
        (setf l_hashtable (aref (slot-value (JR.lexicalField this 'f_valueList) 'f_objectArray) l_index))
        (cl-return-from jreturn l_hashtable))))
(JR.inheritStatics "KeyValuePersistance" "BasicPersitance")


(JR.classPackage "KeyValuePersistance" "org.allbinary.game.configuration.persistance")

