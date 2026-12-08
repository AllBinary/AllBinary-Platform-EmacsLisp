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

(defclass BasicPersitance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_persistanceStrings :initform nil)
   (f_platformRecordIdUtil :initform nil)
   (f_recordId :initform nil)
   (f_valueList :initform nil)
   (f_idList :initform nil)))

    
(defun BasicPersitance.jnew_1 (l_recordId)
  (let ((this (make-instance 'BasicPersitance)))
    (BasicPersitance.jinit_1 this l_recordId)
    this))

(defun BasicPersitance.jinit_1 (this l_recordId)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_persistanceStrings) (PersistanceStrings.jm_getInstance_0))
    (setf (slot-value this 'f_platformRecordIdUtil) (PlatformRecordIdUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_valueList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_idList) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_recordId) l_recordId)))
  this)

    
(unless (fboundp 'jm_deleteRecoreStore_1) (cl-defgeneric jm_deleteRecoreStore_1 (this p1)))
(cl-defmethod jm_deleteRecoreStore_1 ((this BasicPersitance) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (RecordStore.jm_deleteRecordStore_1 (jm_getRecordId_1 this l_abeClientInformation)))))

    
(unless (fboundp 'jm_deleteAll_1) (cl-defgeneric jm_deleteAll_1 (this p1)))
(cl-defmethod jm_deleteAll_1 ((this BasicPersitance) l_abeClientInformation)
  (let (l_size l_integer l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_idList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_integer (aref (slot-value (JR.lexicalField this 'f_idList) 'f_objectArray) l_index))
            (jm_delete_2 this l_abeClientInformation (jm_intValue_0 l_integer)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 this))))

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this BasicPersitance) l_abeClientInformation l_deleteId)
  (let (l_recordStore)
    (cl-block jreturn
        (setf l_recordStore (NullRecordStore.jstatic_NULL_RECORD_STORE))
        (unwind-protect (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_DELETING_WITH_ID)) l_deleteId)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))
            (setf l_recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this l_abeClientInformation) t))
            (jm_deleteRecord_1 l_recordStore l_deleteId)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_recordStore))
                (progn
                (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_CLOSING_RECORDSTORE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete))
                (jm_closeRecordStore_0 l_recordStore))))))))

    
(unless (fboundp 'jm_getRecordId_1) (cl-defgeneric jm_getRecordId_1 (this p1)))
(cl-defmethod jm_getRecordId_1 ((this BasicPersitance) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRecordId_2 (JR.lexicalField this 'f_platformRecordIdUtil) l_abeClientInformation (JR.lexicalField this 'f_recordId))))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BasicPersitance))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_valueList)))))

    
(unless (fboundp 'jm_getIds_0) (cl-defgeneric jm_getIds_0 (this)))
(cl-defmethod jm_getIds_0 ((this BasicPersitance))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_idList)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this BasicPersitance))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_valueList))
        (jm_clear_0 (JR.lexicalField this 'f_idList)))))


(JR.classPackage "BasicPersitance" "org.allbinary.game.configuration.persistance")

