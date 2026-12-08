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
;;;; package org.allbinary.business.time.created

(defclass TimeCreatedView (JObject)
  ((f_timeCreated :initform nil)))

(JR.registerInterfaces (quote TimeCreatedView) (quote (DomNodeInterface )))

    
(defun TimeCreatedView.jnew_1 (l_timeCreated)
  (let ((this (make-instance 'TimeCreatedView)))
    (TimeCreatedView.jinit_1 this l_timeCreated)
    this))

(defun TimeCreatedView.jinit_1 (this l_timeCreated)
  (JR.overload (list
    (list (function TimeCreatedView.jinit_1__1) (list "?" "L:TimeCreated"))
    (list (function TimeCreatedView.jinit_1__2) (list "?" "L:Node"))) this l_timeCreated))

(defun TimeCreatedView.jinit_1__1 (this l_timeCreated)
    
  (let ()
    (cl-block jreturn
        (jm_setTimeCreated_1 this l_timeCreated)))
  this)

    
(defun TimeCreatedView.jinit_1__2 (this l_node)
    
  (let ()
    (cl-block jreturn
        (jm_setTimeCreated_1 this (TimeCreated.jnew_1 (DomNodeHelper.jm_getTextNodeValue_1 l_node)))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this TimeCreatedView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createTextNode_3 l_document (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED) (jm_toString_0 (jm_getTimeCreated_0 this)))))))

    
(unless (fboundp 'jm_getTimeCreated_0) (cl-defgeneric jm_getTimeCreated_0 (this)))
(cl-defmethod jm_getTimeCreated_0 ((this TimeCreatedView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeCreated)))))

    
(unless (fboundp 'jm_setTimeCreated_1) (cl-defgeneric jm_setTimeCreated_1 (this p1)))
(cl-defmethod jm_setTimeCreated_1 ((this TimeCreatedView) l_timeCreated)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeCreated) l_timeCreated))))
(JR.inheritStatics "TimeCreatedView" "DomNodeInterface")


(JR.classPackage "TimeCreatedView" "org.allbinary.business.time.created")

