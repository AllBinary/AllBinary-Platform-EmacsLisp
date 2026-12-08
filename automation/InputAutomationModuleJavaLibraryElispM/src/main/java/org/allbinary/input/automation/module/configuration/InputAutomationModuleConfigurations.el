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
;;;; package org.allbinary.input.automation.module.configuration

(defclass InputAutomationModuleConfigurations (JObject)
  ((f_logUtil :initform nil)
   (f_hashMap :initform nil)))

    
(defun InputAutomationModuleConfigurations.jnew_2 (l_abeClientInformation l_file)
  (let ((this (make-instance 'InputAutomationModuleConfigurations)))
    (InputAutomationModuleConfigurations.jinit_2 this l_abeClientInformation l_file)
    this))

(defun InputAutomationModuleConfigurations.jinit_2 (this l_abeClientInformation l_file)
  (JR.overload (list
    (list (function InputAutomationModuleConfigurations.jinit_2__1) (list "?" "L:AbeClientInformationInterface" "L:File"))
    (list (function InputAutomationModuleConfigurations.jinit_2__2) (list "?" "L:AbeClientInformationInterface" "L:Document"))) this l_abeClientInformation l_file))

(defun InputAutomationModuleConfigurations.jinit_2__1 (this l_abeClientInformation l_file)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_bytes l_idFile l_length l_data l_endIndex l_document l_nodeList l_nameNodeList l_node l_index)
    (cl-block jreturn
        (jm_setHashMap_1 this (HashMap.jnew_0))
        (setf l_bytes (JR.tagArray "B" (JR.newArray 0 100000)))
        (setf l_idFile (FileInputStream.jnew_1 l_file))
        (setf l_length (jm_read_1 l_idFile l_bytes))
        (setf l_data (JR.newString l_bytes))
        (setf l_endIndex (JR.lastIndexOf l_data ?\>))
        (setf l_document (DomDocumentHelper.jm_create_1 (JR.substring l_data 0 (JR.i32 (+ l_endIndex 1)))))
        (setf l_nodeList (jm_getElementsByTagName_1 l_document (NewInputAutomationModulesData.jstatic_NAME)))
        (if (> (jm_getLength_0 l_nodeList) 0)
            (progn
            (setf l_nameNodeList (jm_getElementsByTagName_1 l_document (InputAutomationModuleData.jstatic_NAME)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Module(s) Specified: " (JR.str (jm_getLength_0 l_nameNodeList))) this "Contructor")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nameNodeList))
                    (cl-block jcontinue
                (setf l_node (jm_item_1 l_nameNodeList l_index))
                (jm_add_1 this (InputAutomationModuleConfiguration.jnew_2 l_abeClientInformation l_node)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))))
  this)

    
(defun InputAutomationModuleConfigurations.jinit_2__2 (this l_abeClientInformation l_document)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_nameNodeList l_node l_index)
    (cl-block jreturn
        (jm_setHashMap_1 this (HashMap.jnew_0))
        (setf l_nameNodeList (jm_getElementsByTagName_1 l_document (InputAutomationModuleData.jstatic_NAME)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Module(s) Specified: " (JR.str (jm_getLength_0 l_nameNodeList))) this "Contructor")
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nameNodeList))
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nameNodeList l_index))
            (jm_add_1 this (InputAutomationModuleConfiguration.jnew_2 l_abeClientInformation l_node)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(defun InputAutomationModuleConfigurations.jnew_1 (l_inputAutomationModuleConfigurationList)
  (let ((this (make-instance 'InputAutomationModuleConfigurations)))
    (InputAutomationModuleConfigurations.jinit_1 this l_inputAutomationModuleConfigurationList)
    this))

(defun InputAutomationModuleConfigurations.jinit_1 (this l_inputAutomationModuleConfigurationList)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_size l_inputAutomationModuleConfiguration l_index)
    (cl-block jreturn
        (jm_setHashMap_1 this (HashMap.jnew_0))
        (setf l_size (jm_size_0 l_inputAutomationModuleConfigurationList))
        (setf l_inputAutomationModuleConfiguration nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_inputAutomationModuleConfiguration (jm_get_1 l_inputAutomationModuleConfigurationList l_index))
            (jm_add_1 this l_inputAutomationModuleConfiguration))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(defun InputAutomationModuleConfigurations.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleConfigurations)))
    (InputAutomationModuleConfigurations.jinit_0 this)
    this))

(defun InputAutomationModuleConfigurations.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_setHashMap_1 this (HashMap.jnew_0))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this InputAutomationModuleConfigurations) l_inputAutomationModuleConfiguration)
  (let ()
    (cl-block jreturn
        (jm_put_2 (jm_getHashMap_0 this) (jm_getClassName_0 l_inputAutomationModuleConfiguration) l_inputAutomationModuleConfiguration))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this InputAutomationModuleConfigurations) l_inputAutomationModuleConfiguration)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (jm_getHashMap_0 this) (jm_getClassName_0 l_inputAutomationModuleConfiguration)))))

    
(unless (fboundp 'jm_getHashMap_0) (cl-defgeneric jm_getHashMap_0 (this)))
(cl-defmethod jm_getHashMap_0 ((this InputAutomationModuleConfigurations))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashMap)))))

    
(unless (fboundp 'jm_setHashMap_1) (cl-defgeneric jm_setHashMap_1 (this p1)))
(cl-defmethod jm_setHashMap_1 ((this InputAutomationModuleConfigurations) l_hashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap))))


(JR.classPackage "InputAutomationModuleConfigurations" "org.allbinary.input.automation.module.configuration")

