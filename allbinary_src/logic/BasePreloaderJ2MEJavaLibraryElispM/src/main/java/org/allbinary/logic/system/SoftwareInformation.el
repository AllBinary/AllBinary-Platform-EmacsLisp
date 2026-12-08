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
;;;; package org.allbinary.logic.system

(defclass SoftwareInformation (JObject)
  ((f_name :initform nil)
   (f_shortName :initform nil)
   (f_version :initform nil)))

    
(defun SoftwareInformation.jnew_3 (l_name l_version l_shortName)
  (let ((this (make-instance 'SoftwareInformation)))
    (SoftwareInformation.jinit_3 this l_name l_version l_shortName)
    this))

(defun SoftwareInformation.jinit_3 (this l_name l_version l_shortName)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_version) l_version)
        (setf (JR.lexicalField this 'f_shortName) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_shortName) (KotlinUtil.jm_getShortName_0))))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SoftwareInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this SoftwareInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_version)))))

    
(unless (fboundp 'jm_toShortString_0) (cl-defgeneric jm_toShortString_0 (this)))
(cl-defmethod jm_toShortString_0 ((this SoftwareInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_shortName)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this SoftwareInformation))
  (let (l_NAME l_VERSION l_stringBuffer)
    (cl-block jreturn
        (setf l_NAME "Name: ")
        (setf l_VERSION "Version: ")
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer l_NAME)
        (jm_append_1 l_stringBuffer (jm_getName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer l_VERSION)
        (jm_append_1 l_stringBuffer (jm_getVersion_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "SoftwareInformation" "org.allbinary.logic.system")

