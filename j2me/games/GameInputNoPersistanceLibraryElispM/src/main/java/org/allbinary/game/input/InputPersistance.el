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

;GameInputNoPersistanceLibrary
(defclass InputPersistance (BasicPersitance)
  ((f_hashtableUtil :initform nil)))

    
(defun InputPersistance.jnew_1 (l_name)
  (let ((this (make-instance 'InputPersistance)))
    (InputPersistance.jinit_1 this l_name)
    this))

(defun InputPersistance.jinit_1 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicPersitance" 1 this l_name)
    (setf (slot-value this 'f_hashtableUtil) (HashtableUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_loadAll_1) (cl-defgeneric jm_loadAll_1 (this p1)))
(cl-defmethod jm_loadAll_1 ((this InputPersistance) l_abeClientInformation)
  (let (l_recordStore l_recordEnum l_hashtable l_stringBuffer l_smallIntegerSingletonFactory l_id)
    (cl-block jreturn
        (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
        (setf l_recordEnum (jm_enumerateRecords_3 l_recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
        (setf l_hashtable nil)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_id 0)
        (cl-block jbreak (while (jm_hasNextElement_0 l_recordEnum)
                (cl-block jcontinue
            (setf l_id (jm_nextRecordId_0 l_recordEnum))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOADING_ID)) l_id)) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
            (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
            (jm_add_1 (JR.lexicalField this 'f_valueList) l_hashtable)
            (jm_add_1 (JR.lexicalField this 'f_idList) (jm_getAt_1 l_smallIntegerSingletonFactory l_id)))))
        (jm_closeRecordStore_0 l_recordStore))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this InputPersistance) l_abeClientInformation l_hashtable)
  (let (l_recordStore l_gameActionInput l_list l_input l_inputObjectArray l_size l_index2 l_index)
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_NOT_SAVING)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_hashtable))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
        (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
        (setf l_gameActionInput nil)
        (setf l_list nil)
        (setf l_input nil)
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
                (setf l_input (jm_get_1 l_list l_index2)))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_closeRecordStore_0 l_recordStore))))
(JR.inheritStatics "InputPersistance" "BasicPersitance")


(JR.classPackage "InputPersistance" "org.allbinary.game.input")

