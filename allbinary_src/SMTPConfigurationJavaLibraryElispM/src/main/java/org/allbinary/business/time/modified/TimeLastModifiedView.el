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
;;;; package org.allbinary.business.time.modified

(defclass TimeLastModifiedView (JObject)
  ((f_timeLastModified :initform nil)))

(JR.registerInterfaces (quote TimeLastModifiedView) (quote (DomNodeInterface )))

    
(defun TimeLastModifiedView.jnew_1 (l_timeLastModified)
  (let ((this (make-instance 'TimeLastModifiedView)))
    (TimeLastModifiedView.jinit_1 this l_timeLastModified)
    this))

(defun TimeLastModifiedView.jinit_1 (this l_timeLastModified)
  (JR.overload (list
    (list (function TimeLastModifiedView.jinit_1__1) (list "?" "L:TimeLastModified"))
    (list (function TimeLastModifiedView.jinit_1__2) (list "?" "L:Node"))) this l_timeLastModified))

(defun TimeLastModifiedView.jinit_1__1 (this l_timeLastModified)
    
  (let ()
    (cl-block jreturn
        (jm_setTimeLastModified_1 this l_timeLastModified)))
  this)

    
(defun TimeLastModifiedView.jinit_1__2 (this l_node)
    
  (let ()
    (cl-block jreturn
        (jm_setTimeLastModified_1 this (TimeLastModified.jnew_1 (DomNodeHelper.jm_getTextNodeValue_1 l_node)))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this TimeLastModifiedView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createTextNode_3 l_document (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED) (jm_toString_0 (jm_getTimeLastModified_0 this)))))))

    
(unless (fboundp 'jm_getTimeLastModified_0) (cl-defgeneric jm_getTimeLastModified_0 (this)))
(cl-defmethod jm_getTimeLastModified_0 ((this TimeLastModifiedView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeLastModified)))))

    
(unless (fboundp 'jm_setTimeLastModified_1) (cl-defgeneric jm_setTimeLastModified_1 (this p1)))
(cl-defmethod jm_setTimeLastModified_1 ((this TimeLastModifiedView) l_timeLastModified)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeLastModified) l_timeLastModified))))
(JR.inheritStatics "TimeLastModifiedView" "DomNodeInterface")


(JR.classPackage "TimeLastModifiedView" "org.allbinary.business.time.modified")

