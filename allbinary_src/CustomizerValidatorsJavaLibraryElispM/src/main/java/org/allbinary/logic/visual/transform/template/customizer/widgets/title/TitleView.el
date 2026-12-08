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
;;;; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

(defclass TitleView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_title :initform nil)))

(JR.registerInterfaces (quote TitleView) (quote (DomNodeInterface )))

(defvar TitleView.jcell_NAME :jnone)
(defun TitleView.jstatic_NAME ()
  (when (eq TitleView.jcell_NAME :jnone) (setq TitleView.jcell_NAME nil) (setq TitleView.jcell_NAME "None"))
  TitleView.jcell_NAME)
(defun TitleView.jset_NAME (value) (setq TitleView.jcell_NAME value))
(gv-define-simple-setter TitleView.jstatic_NAME TitleView.jset_NAME)

    
(defun TitleView.jnew_0 ()
  (let ((this (make-instance 'TitleView)))
    (TitleView.jinit_0 this)
    this))

(defun TitleView.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) (TitleView.jstatic_NAME))))
  this)

    
(defun TitleView.jnew_1 (l_node)
  (let ((this (make-instance 'TitleView)))
    (TitleView.jinit_1 this l_node)
    this))

(defun TitleView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function TitleView.jinit_1__1) (list "?" "L:Node"))
    (list (function TitleView.jinit_1__2) (list "?" "L:HashMap"))) this l_node))

(defun TitleView.jinit_1__1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let (l_titleTextNode l_valueNode)
    (cl-block jreturn
        (setf l_titleTextNode (DomSearchHelper.jm_getNode_2 (slot-value (TitleData.jm_getInstance_0) 'f_TEXT) (jm_getChildNodes_0 l_node)))
        (setf l_valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_titleTextNode)))
        (setf (JR.lexicalField this 'f_title) (DomNodeHelper.jm_getTextNodeValue_1 l_valueNode))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_title))
            (progn
            (setf (JR.lexicalField this 'f_title) (TitleView.jstatic_NAME))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Title: " (JR.str (jm_getTitle_0 this))) this "Consructor()")))))
  this)

    
(defun TitleView.jinit_1__2 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (jm_getFormData_1 this l_hashMap)))
  this)

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this TitleView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_title)))))

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this TitleView) l_hashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) (jm_get_1 l_hashMap (slot-value (TitleData.jm_getInstance_0) 'f_TEXT)))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_title))
            (progn
            (setf (JR.lexicalField this 'f_title) (TitleView.jstatic_NAME)))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this TitleView))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (TitleData.jm_getInstance_0) 'f_TEXT) (jm_getTitle_0 this))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this TitleView) l_document)
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TitleView HashMap: " (jm_toString_0 l_hashMap)) this "toXmlNode()")))
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (TitleData.jm_getInstance_0) 'f_NAME) l_hashMap)))))
(JR.inheritStatics "TitleView" "DomNodeInterface")


(JR.classPackage "TitleView" "org.allbinary.logic.visual.transform.template.customizer.widgets.title")

