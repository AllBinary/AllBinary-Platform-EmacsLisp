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

(defclass Group (JObject)
  ((f_name :initform nil)
   (f_teamId :initform 0)
   (f_string :initform nil)))

(JR.registerInterfaces (quote Group) (quote (GroupInterface )))

    
(defun Group.jnew_2 (l_teamName l_teamId)
  (let ((this (make-instance 'Group)))
    (Group.jinit_2 this l_teamName l_teamId)
    this))

(defun Group.jinit_2 (this l_teamName l_teamId)
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_string) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_teamId) l_teamId)
        (jm_setName_1 this l_teamName)))
  this)

    
(unless (fboundp 'jm_getGroupName_0) (cl-defgeneric jm_getGroupName_0 (this)))
(cl-defmethod jm_getGroupName_0 ((this Group))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this Group) l_name)
  (let (l_groupCommonFactory l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf l_groupCommonFactory (GroupCommonFactory.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value l_groupCommonFactory 'f_GROUP_NAME_LABEL))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_name))
        (jm_append_1 l_stringBuffer (slot-value l_groupCommonFactory 'f_ID_LABEL))
        (jm_appendshort_1 l_stringBuffer (JR.lexicalField this 'f_teamId))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getGroupId_0) (cl-defgeneric jm_getGroupId_0 (this)))
(cl-defmethod jm_getGroupId_0 ((this Group))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_teamId)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Group))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_string)))))
(JR.inheritStatics "Group" "GroupInterface")


(JR.classPackage "Group" "org.allbinary.game.identification")

