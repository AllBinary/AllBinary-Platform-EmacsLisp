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
;;;; package org.allbinary.game.input

;GameInputPersistanceLibrary
(defclass InputPersistance (BasicPersitance)
  ((f_tsUtil :initform nil)
   (f_hashtableUtil :initform nil)))

    
(defun InputPersistance.jnew_1 (l_name)
  (let ((this (make-instance 'InputPersistance)))
    (InputPersistance.jinit_1 this l_name)
    this))

(defun InputPersistance.jinit_1 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicPersitance" 1 this l_name)
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_hashtableUtil) (HashtableUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_loadAll_1) (cl-defgeneric jm_loadAll_1 (this p1)))
(cl-defmethod jm_loadAll_1 ((this InputPersistance) l_abeClientInformation)
  (let (l_recordStore l_recordEnum l_gameActionInputId l_inputId l_gameActionInput l_input l_hashtable l_gameKeyFactory l_stringBuffer l_inputFactory l_smallIntegerSingletonFactory l_stdUtil l_recordAsBytes l_byteArrayInputStream l_inputStream l_id l_value l_gameActionInputIdAsString)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (setf l_recordEnum (jm_enumerateRecords_3 l_recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
            (setf l_gameActionInputId 0)
            (setf l_inputId 0)
            (setf l_gameActionInput nil)
            (setf l_input nil)
            (setf l_hashtable nil)
            (setf l_gameKeyFactory (GameKeyMappingFactory.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_inputFactory (InputFactory.jm_getInstance_0))
            (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
            (setf l_stdUtil (StdUtil.jm_getInstance_0))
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
                    (setf l_hashtable (jm_createHashtable_0 l_stdUtil))
                    (setf l_value 0)
                    (cl-block jbreak (while (> (jm_available_0 l_inputStream) 0)
                            (cl-block jcontinue
                        (setf l_gameActionInputIdAsString (jm_readUTF_0 l_inputStream))
                        (setf l_value (Integer.jm_parseInt_1 l_gameActionInputIdAsString))
                        (setf l_gameActionInputId (JR.i64 l_value))
                        (jm_readUTF_0 l_inputStream)
                        (setf l_value (Integer.jm_parseInt_1 (jm_readUTF_0 l_inputStream)))
                        (setf l_inputId (JR.i64 l_value))
                        (setf l_gameActionInput (jm_getGameKey_1 l_gameKeyFactory (JR.i32 l_gameActionInputId)))
                        (setf l_input (jm_getInstanceById_1 l_inputFactory (JR.i32 l_inputId)))
                        (if (or (eq l_input (slot-value l_inputFactory 'f_NO_INPUT)) (null l_gameActionInput))
                            (progn
                            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                            (if (eq l_input (slot-value l_inputFactory 'f_NO_INPUT))
                                (progn
                                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_ERROR_LOADING_ID))
                                (jm_appendlong_1 l_stringBuffer l_inputId)
                                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_GAME_ACTION_INPUT))
                                (jm_appendlong_1 l_stringBuffer l_gameActionInputId)
                                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))))
                            (if (null l_gameActionInput)
                                (progn
                                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_ERROR_LOADING))
                                (jm_appendlong_1 l_stringBuffer l_gameActionInputId)
                                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_ID))
                                (jm_appendlong_1 l_stringBuffer l_inputId)
                                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL)))))
                            (progn
                            nil))
                        (jm_put_2 l_hashtable l_input l_gameActionInput))))
                    (jm_add_1 (JR.lexicalField this 'f_valueList) l_hashtable)
                    (jm_add_1 (JR.lexicalField this 'f_idList) (jm_getAt_1 l_smallIntegerSingletonFactory l_id)))
                    (progn
                    nil)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_recordStore))
                (progn
                (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_CLOSING_RECORDSTORE) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
                (jm_closeRecordStore_0 l_recordStore))))))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this InputPersistance) l_abeClientInformation l_hashtable)
  (let (l_recordStore l_stringBuffer l_byteArrayOutputStream l_outputStream l_gameActionInput l_list l_input l_savedGameBytes l_commonSeps l_smallIntegerSingletonFactory l_inputObjectArray l_size l_gameActionInputIdAsString l_inputIdAsString l_index2 l_index)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_SAVING)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_hashtable))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (setf l_byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (setf l_outputStream (DataOutputStream.jnew_1 l_byteArrayOutputStream))
            (setf l_gameActionInput nil)
            (setf l_list nil)
            (setf l_input nil)
            (setf l_savedGameBytes nil)
            (setf l_commonSeps (CommonSeps.jm_getInstance_0))
            (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
            (setf l_inputObjectArray (jm_getKeysAsArray_1 (JR.lexicalField this 'f_hashtableUtil) l_hashtable))
            (setf l_size (length l_inputObjectArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_gameActionInput (aref l_inputObjectArray l_index))
                (setf l_list (jm_get_1 l_hashtable (aref l_inputObjectArray l_index)))
                (progn
                    (setf l_index2 0)
                    (cl-block jbreak (while (< l_index2 (jm_size_0 l_list))
                        (cl-block jcontinue
                    (setf l_gameActionInputIdAsString (JR.toString (jm_getAt_1 l_smallIntegerSingletonFactory (jm_getId_0 l_gameActionInput))))
                    (jm_writeUTF_1 l_outputStream l_gameActionInputIdAsString)
                    (jm_writeUTF_1 l_outputStream (slot-value l_commonSeps 'f_EQUALS))
                    (setf l_input (aref (slot-value l_list 'f_objectArray) l_index2))
                    (setf l_inputIdAsString (JR.toString (jm_getAt_1 l_smallIntegerSingletonFactory (jm_getId_0 l_input))))
                    (jm_writeUTF_1 l_outputStream l_inputIdAsString))
                        (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_savedGameBytes (jm_toByteArray_0 l_byteArrayOutputStream))
            (jm_addRecord_3 l_recordStore l_savedGameBytes 0 (length l_savedGameBytes))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_recordStore))
                (progn
                (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_CLOSING_RECORDSTORE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
                (jm_closeRecordStore_0 l_recordStore))))))))
(JR.inheritStatics "InputPersistance" "BasicPersitance")


(JR.classPackage "InputPersistance" "org.allbinary.game.input")

