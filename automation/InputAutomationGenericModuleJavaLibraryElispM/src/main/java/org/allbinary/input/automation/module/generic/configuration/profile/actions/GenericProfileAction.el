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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(defclass GenericProfileAction (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_genericProfileActionScript :initform nil)
   (f_genericProfileActionJPanel :initform nil)))

(JR.registerInterfaces (quote GenericProfileAction) (quote (DomNodeInterface )))

    
(defun GenericProfileAction.jnew_2 (l_genericProfileActionJPanel l_node)
  (let ((this (make-instance 'GenericProfileAction)))
    (GenericProfileAction.jinit_2 this l_genericProfileActionJPanel l_node)
    this))

(defun GenericProfileAction.jinit_2 (this l_genericProfileActionJPanel l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_actionNameNode)
    (cl-block jreturn
        (setf l_actionNameNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNameNode))
            (progn
            (setf (JR.lexicalField this 'f_name) (DomNodeHelper.jm_getTextNodeValue_1 l_actionNameNode)))
            (progn
            (JR.throw (JR.newException "Exception" "Profile Action Name Node Null"))))
        (jm_setGenericProfileActionScript_1 this (GenericProfileActionScript.jnew_2 (JR.lexicalField this 'f_genericProfileActionJPanel) l_node))))
  this)

    
(defun GenericProfileAction.jnew_1 (l_name)
  (let ((this (make-instance 'GenericProfileAction)))
    (GenericProfileAction.jinit_1 this l_name)
    this))

(defun GenericProfileAction.jinit_1 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (jm_setGenericProfileActionScript_1 this (GenericProfileActionScript.jnew_1 (JR.lexicalField this 'f_genericProfileActionJPanel)))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GenericProfileAction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GenericProfileAction) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this GenericProfileAction))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (GenericProfileActionData.jstatic_NAME) (JR.lexicalField this 'f_name))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfileAction) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (GenericProfileActionData.jstatic_NAME) (jm_toHashMap_0 this)))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 (jm_getGenericProfileActionScript_0 this) l_document))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_getGenericProfileActionScript_0) (cl-defgeneric jm_getGenericProfileActionScript_0 (this)))
(cl-defmethod jm_getGenericProfileActionScript_0 ((this GenericProfileAction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActionScript)))))

    
(unless (fboundp 'jm_setGenericProfileActionScript_1) (cl-defgeneric jm_setGenericProfileActionScript_1 (this p1)))
(cl-defmethod jm_setGenericProfileActionScript_1 ((this GenericProfileAction) l_genericProfileActionScript)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionScript) l_genericProfileActionScript))))
(JR.inheritStatics "GenericProfileAction" "DomNodeInterface")


(JR.classPackage "GenericProfileAction" "org.allbinary.input.automation.module.generic.configuration.profile.actions")

