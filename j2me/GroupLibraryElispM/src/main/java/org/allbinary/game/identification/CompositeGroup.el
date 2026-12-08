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
;;;; package org.allbinary.game.identification

(defclass CompositeGroup (JObject)
  ((f_logUtil :initform nil)
   (f_groupInterface :initform nil)
   (f_list :initform nil)))

    
(defun CompositeGroup.jnew_1 (l_groupInterface)
  (let ((this (make-instance 'CompositeGroup)))
    (CompositeGroup.jinit_1 this l_groupInterface)
    this))

(defun CompositeGroup.jinit_1 (this l_groupInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_groupInterface) l_groupInterface)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this CompositeGroup))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this CompositeGroup) l_groupInterface)
  (let (l_commonStrings l_groupCommonFactory l_stringBuffer)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_groupCommonFactory (GroupCommonFactory.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value l_groupCommonFactory 'f_ADDING_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_0 l_groupInterface))
        (jm_append_1 l_stringBuffer (slot-value l_groupCommonFactory 'f_TO_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_groupInterface)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_ADD))
        (jm_add_1 (JR.lexicalField this 'f_list) l_groupInterface))))

    
(unless (fboundp 'jm_isInGroup_1) (cl-defgeneric jm_isInGroup_1 (this p1)))
(cl-defmethod jm_isInGroup_1 ((this CompositeGroup) l_groupInterface)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (JR.lexicalField this 'f_list) l_groupInterface)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getGroup_0) (cl-defgeneric jm_getGroup_0 (this)))
(cl-defmethod jm_getGroup_0 ((this CompositeGroup))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_groupInterface)))))


(JR.classPackage "CompositeGroup" "org.allbinary.game.identification")

