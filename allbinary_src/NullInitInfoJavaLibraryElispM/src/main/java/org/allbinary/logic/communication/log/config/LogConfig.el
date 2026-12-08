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
;;;; package org.allbinary.logic.communication.log.config

(defclass LogConfig (JObject)
  ((f_isEnabled :initform nil)
   (f_name :initform nil)
   (f_description :initform nil)
   (f_path :initform nil)
   (f_fileName :initform nil)))

    
(defun LogConfig.jnew_4 (l_aName l_aDescription l_aPath l_aFileName)
  (let ((this (make-instance 'LogConfig)))
    (LogConfig.jinit_4 this l_aName l_aDescription l_aPath l_aFileName)
    this))

(defun LogConfig.jinit_4 (this l_aName l_aDescription l_aPath l_aFileName)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isEnabled) nil)
        (setf (JR.lexicalField this 'f_name) l_aName)
        (setf (JR.lexicalField this 'f_description) l_aDescription)
        (setf (JR.lexicalField this 'f_path) l_aPath)
        (setf (JR.lexicalField this 'f_fileName) l_aFileName)))
  this)

    
(defun LogConfig.jnew_1 (l_node)
  (let ((this (make-instance 'LogConfig)))
    (LogConfig.jinit_1 this l_node)
    this))

(defun LogConfig.jinit_1 (this l_node)
    
    
    
    
    
  (let (l_enabledValueNode l_isEnabledString l_logConfigData l_nameValueNode l_descriptionValueNode l_fileValueNode)
    (cl-block jreturn
        (setf l_enabledValueNode (DomSearchHelper.jm_getNode_2 (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (jm_getChildNodes_0 l_node)))
        (setf l_isEnabledString (DomNodeHelper.jm_getTextNodeValue_1 l_enabledValueNode))
        (setf (JR.lexicalField this 'f_isEnabled) (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) l_isEnabledString))
        (setf l_logConfigData (LogConfigData.jm_getInstance_0))
        (setf l_nameValueNode (DomSearchHelper.jm_getNode_2 (slot-value l_logConfigData 'f_NAME) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_name) (DomNodeHelper.jm_getTextNodeValue_1 l_nameValueNode))
        (setf l_descriptionValueNode (DomSearchHelper.jm_getNode_2 (slot-value l_logConfigData 'f_DESCRIPTION) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_description) (DomNodeHelper.jm_getTextNodeValue_1 l_descriptionValueNode))
        (setf l_fileValueNode (DomSearchHelper.jm_getNode_2 (slot-value l_logConfigData 'f_FILE) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_fileName) (DomNodeHelper.jm_getTextNodeValue_1 l_fileValueNode))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this LogConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this LogConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isEnabled)))))

    
(unless (fboundp 'jm_enable_0) (cl-defgeneric jm_enable_0 (this)))
(cl-defmethod jm_enable_0 ((this LogConfig))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isEnabled) t))))

    
(unless (fboundp 'jm_disable_0) (cl-defgeneric jm_disable_0 (this)))
(cl-defmethod jm_disable_0 ((this LogConfig))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isEnabled) nil))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this LogConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this LogConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fileName)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this LogConfig) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this LogConfig) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_description) l_value))))

    
(unless (fboundp 'jm_setPath_1) (cl-defgeneric jm_setPath_1 (this p1)))
(cl-defmethod jm_setPath_1 ((this LogConfig) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_path) l_value))))

    
(unless (fboundp 'jm_setFileName_1) (cl-defgeneric jm_setFileName_1 (this p1)))
(cl-defmethod jm_setFileName_1 ((this LogConfig) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileName) l_value))))

    
(unless (fboundp 'jm_getTypeVector_0) (cl-defgeneric jm_getTypeVector_0 (this)))
(cl-defmethod jm_getTypeVector_0 ((this LogConfig))
  (let (l_logKeyVector)
    (cl-block jreturn
        (setf l_logKeyVector (BasicArrayListD.jnew_0))
        (cl-return-from jreturn l_logKeyVector))))


(JR.classPackage "LogConfig" "org.allbinary.logic.communication.log.config")

