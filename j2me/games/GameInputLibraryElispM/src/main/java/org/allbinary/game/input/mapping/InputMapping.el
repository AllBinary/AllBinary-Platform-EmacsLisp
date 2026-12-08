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
;;;; package org.allbinary.game.input.mapping

(defclass InputMapping (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_hashtable :initform nil)
   (f_mappedList :initform nil)))

    
(defun InputMapping.jnew_0 ()
  (let ((this (make-instance 'InputMapping)))
    (InputMapping.jinit_0 this)
    this))

(defun InputMapping.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_mappedList) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTotalMapped_0) (cl-defgeneric jm_getTotalMapped_0 (this)))
(cl-defmethod jm_getTotalMapped_0 ((this InputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_hashtable))))))

    
(unless (fboundp 'jm_isDefaultNew_0) (cl-defgeneric jm_isDefaultNew_0 (this)))
(cl-defmethod jm_isDefaultNew_0 ((this InputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getDefault_0) (cl-defgeneric jm_getDefault_0 (this)))
(cl-defmethod jm_getDefault_0 ((this InputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputToGameKeyMapping.jm_getNullInstance_0)))))

    
(unless (fboundp 'jm_removeAll_0) (cl-defgeneric jm_removeAll_0 (this)))
(cl-defmethod jm_removeAll_0 ((this InputMapping))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_hashtable))
        (jm_clear_0 (JR.lexicalField this 'f_mappedList)))))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this InputMapping) l_input l_mappedToInput)
  (let (l_stringBuffer l_stringUtil l_list)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil l_input))
        (jm_append_1 l_stringBuffer " == ")
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil l_mappedToInput))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "InputMapping::remove")
        (setf l_list (jm_getMappedInput_1 this l_input))
        (if (jm_contains_1 l_list l_mappedToInput)
            (progn
            (jm_remove_1 l_list l_mappedToInput)
            (jm_remove_1 (JR.lexicalField this 'f_mappedList) l_mappedToInput)
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "Removed: ")
            (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil l_input))
            (jm_append_1 l_stringBuffer " == ")
            (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil l_mappedToInput))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "InputMapping::remove"))
            (progn
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "Not Deleted: ")
            (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil l_input))
            (jm_append_1 l_stringBuffer " == ")
            (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil l_mappedToInput))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "InputMapping::remove"))))))

    
(unless (fboundp 'jm_addMapping_1) (cl-defgeneric jm_addMapping_1 (this p1)))
(cl-defmethod jm_addMapping_1 ((this InputMapping) l_inputToGameKeyMapping)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this InputMapping) l_input l_mappedToInput)
  (let (l_list)
    (cl-block jreturn
        (setf l_list (jm_getMappedInput_1 this l_input))
        (if (not (jm_contains_1 l_list l_mappedToInput))
            (progn
            (jm_add_1 l_list l_mappedToInput)
            (jm_add_1 (JR.lexicalField this 'f_mappedList) l_mappedToInput))))))

    
(unless (fboundp 'jm_isMapped_1) (cl-defgeneric jm_isMapped_1 (this p1)))
(cl-defmethod jm_isMapped_1 ((this InputMapping) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_mappedList) l_input)))))

    
(unless (fboundp 'jm_getMappedInput_1) (cl-defgeneric jm_getMappedInput_1 (this p1)))
(cl-defmethod jm_getMappedInput_1 ((this InputMapping) l_id)
  (let (l_mappingInputCanBeNullList l_list)
    (cl-block jreturn
        (setf l_mappingInputCanBeNullList (jm_get_1 (JR.lexicalField this 'f_hashtable) l_id))
        (if (null l_mappingInputCanBeNullList)
            (progn
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_put_2 (JR.lexicalField this 'f_hashtable) l_id l_list)
            (cl-return-from jreturn l_list)))
        (cl-return-from jreturn l_mappingInputCanBeNullList))))

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this InputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))


(JR.classPackage "InputMapping" "org.allbinary.game.input.mapping")

