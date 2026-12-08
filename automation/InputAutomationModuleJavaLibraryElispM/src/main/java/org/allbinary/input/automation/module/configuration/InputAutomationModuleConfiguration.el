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

(defclass InputAutomationModuleConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_className :initform nil)
   (f_name :initform nil)
   (f_inputAutomationModuleInterface :initform nil)))

    
(defun InputAutomationModuleConfiguration.jnew_0 ()
  (let ((this (make-instance 'InputAutomationModuleConfiguration)))
    (InputAutomationModuleConfiguration.jinit_0 this)
    this))

(defun InputAutomationModuleConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputAutomationModuleConfiguration.jnew_2 (l_abeClientInformation l_node)
  (let ((this (make-instance 'InputAutomationModuleConfiguration)))
    (InputAutomationModuleConfiguration.jinit_2 this l_abeClientInformation l_node)
    this))

(defun InputAutomationModuleConfiguration.jinit_2 (this l_abeClientInformation l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_init_2 this l_abeClientInformation l_node)))
  this)

    
(defun InputAutomationModuleConfiguration.jnew_3 (l_abeClientInformation l_name l_className)
  (let ((this (make-instance 'InputAutomationModuleConfiguration)))
    (InputAutomationModuleConfiguration.jinit_3 this l_abeClientInformation l_name l_className)
    this))

(defun InputAutomationModuleConfiguration.jinit_3 (this l_abeClientInformation l_name l_className)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_setClassName_1 this l_className)
        (jm_init_1 this l_abeClientInformation)))
  this)

    
(defun InputAutomationModuleConfiguration.jnew_1 (l_inputAutomationModuleInterface)
  (let ((this (make-instance 'InputAutomationModuleConfiguration)))
    (InputAutomationModuleConfiguration.jinit_1 this l_inputAutomationModuleInterface)
    this))

(defun InputAutomationModuleConfiguration.jinit_1 (this l_inputAutomationModuleInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setInputAutomationModuleInterface_1 this l_inputAutomationModuleInterface)
        (jm_setClassName_1 this (JR.className (JR.lexicalField this 'f_inputAutomationModuleInterface)))))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this InputAutomationModuleConfiguration) l_abeClientInformation l_node)
  (let (l_nodeList l_classNameNode)
    (cl-block jreturn
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (if (not (null l_nodeList))
            (progn
            (setf l_classNameNode (DomSearchHelper.jm_getNode_2 (DynamicObjectData.jstatic_NAME) l_nodeList))
            (if (not (null l_classNameNode))
                (progn
                (jm_setClassName_1 this (DomNodeHelper.jm_getTextNodeValue_1 l_classNameNode))
                (jm_init_1 this l_abeClientInformation))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Class Node Null" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (InputAutomationData.jstatic_NAME) " Node Has No Children") this "Contructor"))))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this InputAutomationModuleConfiguration) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Name: " (jm_getName_0 this)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "ClassName: " (JR.lexicalField this 'f_className)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
            (jm_setInputAutomationModuleInterface_1 this (jm_getInstance_2 (jm_getInstance_0 (AbeFactory.jm_getInstance_0)) l_abeClientInformation (jm_getClassName_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e)
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toDomNode_1) (cl-defgeneric jm_toDomNode_1 (this p1)))
(cl-defmethod jm_toDomNode_1 ((this InputAutomationModuleConfiguration) l_document)
  (let (l_node l_classNameNode)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (InputAutomationModuleData.jstatic_NAME)))
        (setf l_classNameNode (ModDomHelper.jm_createTextNode_3 l_document (DynamicObjectData.jstatic_NAME) (jm_getClassName_0 this)))
        (jm_appendChild_1 l_node l_classNameNode)
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this InputAutomationModuleConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this InputAutomationModuleConfiguration) l_name)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Name: " l_name) this "setName")
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getClassName_0) (cl-defgeneric jm_getClassName_0 (this)))
(cl-defmethod jm_getClassName_0 ((this InputAutomationModuleConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_className)))))

    
(unless (fboundp 'jm_setClassName_1) (cl-defgeneric jm_setClassName_1 (this p1)))
(cl-defmethod jm_setClassName_1 ((this InputAutomationModuleConfiguration) l_className)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "ClassName : " l_className) this "setClassName")
        (setf (JR.lexicalField this 'f_className) l_className))))

    
(unless (fboundp 'jm_getInputAutomationModuleInterface_0) (cl-defgeneric jm_getInputAutomationModuleInterface_0 (this)))
(cl-defmethod jm_getInputAutomationModuleInterface_0 ((this InputAutomationModuleConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationModuleInterface)))))

    
(unless (fboundp 'jm_setInputAutomationModuleInterface_1) (cl-defgeneric jm_setInputAutomationModuleInterface_1 (this p1)))
(cl-defmethod jm_setInputAutomationModuleInterface_1 ((this InputAutomationModuleConfiguration) l_inputAutomationModuleInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "InputAutomationModuleFactoryInterface : " (JR.str l_inputAutomationModuleInterface)) this "setInputAutomationModuleInterface")
        (setf (JR.lexicalField this 'f_inputAutomationModuleInterface) l_inputAutomationModuleInterface)
        (jm_setName_1 this (jm_getName_0 (JR.lexicalField this 'f_inputAutomationModuleInterface))))))


(JR.classPackage "InputAutomationModuleConfiguration" "org.allbinary.input.automation.module.configuration")

