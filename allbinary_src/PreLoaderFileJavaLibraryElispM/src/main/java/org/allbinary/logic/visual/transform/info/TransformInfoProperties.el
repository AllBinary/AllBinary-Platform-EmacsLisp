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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoProperties (JObject)
  ((f_name :initform nil)
   (f_label :initform nil)
   (f_description :initform nil)
   (f_objectFileName :initform nil)
   (f_objectConfigFileName :initform nil)
   (f_templateFileName :initform nil)))

    
(defun TransformInfoProperties.jnew_6 (l_name l_label l_description l_objectFileName l_objectConfigFileName l_templateFileName)
  (let ((this (make-instance 'TransformInfoProperties)))
    (TransformInfoProperties.jinit_6 this l_name l_label l_description l_objectFileName l_objectConfigFileName l_templateFileName)
    this))

(defun TransformInfoProperties.jinit_6 (this l_name l_label l_description l_objectFileName l_objectConfigFileName l_templateFileName)
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_label) l_label)
        (setf (JR.lexicalField this 'f_description) l_description)
        (setf (JR.lexicalField this 'f_objectFileName) l_objectFileName)
        (setf (JR.lexicalField this 'f_templateFileName) l_templateFileName)
        (setf (JR.lexicalField this 'f_objectConfigFileName) l_objectConfigFileName)))
  this)

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this TransformInfoProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this TransformInfoProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_description) l_value))))

    
(unless (fboundp 'jm_setViewFile_1) (cl-defgeneric jm_setViewFile_1 (this p1)))
(cl-defmethod jm_setViewFile_1 ((this TransformInfoProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectFileName) l_value))))

    
(unless (fboundp 'jm_setTemplateFile_1) (cl-defgeneric jm_setTemplateFile_1 (this p1)))
(cl-defmethod jm_setTemplateFile_1 ((this TransformInfoProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_templateFileName) l_value))))

    
(unless (fboundp 'jm_setObjectConfigFile_1) (cl-defgeneric jm_setObjectConfigFile_1 (this p1)))
(cl-defmethod jm_setObjectConfigFile_1 ((this TransformInfoProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectConfigFileName) l_value))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfoProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this TransformInfoProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_label)))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this TransformInfoProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getViewFile_0) (cl-defgeneric jm_getViewFile_0 (this)))
(cl-defmethod jm_getViewFile_0 ((this TransformInfoProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_objectFileName)))))

    
(unless (fboundp 'jm_getTemplateFile_0) (cl-defgeneric jm_getTemplateFile_0 (this)))
(cl-defmethod jm_getTemplateFile_0 ((this TransformInfoProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_templateFileName)))))

    
(unless (fboundp 'jm_getObjectConfigFile_0) (cl-defgeneric jm_getObjectConfigFile_0 (this)))
(cl-defmethod jm_getObjectConfigFile_0 ((this TransformInfoProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_objectConfigFileName)))))


(JR.classPackage "TransformInfoProperties" "org.allbinary.logic.visual.transform.info")

