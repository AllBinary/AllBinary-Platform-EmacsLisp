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
;;;; package org.allbinary.data.tree.dom

(defclass BasicErrorNodeUtil (JObject)
  ())

    
(defun BasicErrorNodeUtil.jnew_0 ()
  (let ((this (make-instance 'BasicErrorNodeUtil)))
    (BasicErrorNodeUtil.jinit_0 this)
    this))

(defun BasicErrorNodeUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BasicErrorNodeUtil.jm_get_2 (l_document l_errorText)
  (let (l_node)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_node (jm_createElement_1 l_document (slot-value (ErrorData.jm_getInstance_0) 'f_NAME)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ErrorData.jm_getInstance_0) 'f_TEXT) l_errorText))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw (JR.newException "Exception" "Error Node Creation Failure")))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "BasicErrorNodeUtil" "org.allbinary.data.tree.dom")

