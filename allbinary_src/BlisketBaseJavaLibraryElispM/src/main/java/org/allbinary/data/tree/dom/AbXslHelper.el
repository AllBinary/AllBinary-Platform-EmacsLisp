;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2022 AllBinary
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

(defclass AbXslHelper (JObject)
  ())

(defvar AbXslHelper.jcell_instance :jnone)
(defun AbXslHelper.jstatic_instance ()
  (when (eq AbXslHelper.jcell_instance :jnone) (setq AbXslHelper.jcell_instance nil) (setq AbXslHelper.jcell_instance (AbXslHelper.jnew_0)))
  AbXslHelper.jcell_instance)
(defun AbXslHelper.jset_instance (value) (setq AbXslHelper.jcell_instance value))
(gv-define-simple-setter AbXslHelper.jstatic_instance AbXslHelper.jset_instance)

(defun AbXslHelper.jnew_0 ()
  (let ((this (make-instance 'AbXslHelper)))
    (AbXslHelper.jinit_0 this)
    this))

(defun AbXslHelper.jinit_0 (this)
  this)

    
(defun AbXslHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbXslHelper.jstatic_instance)))))

    
(JR.defmethod jm_translate_2 ((this AbXslHelper) l_xslFile l_xmlFile)
  (JR.overload (list
    (list (lambda ( l_xslFile l_xmlFile) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_translate_2 this (jm_getAbsolutePath_0 l_xslFile) (jm_getAbsolutePath_0 l_xmlFile)))))) (list "L:AbFile" "L:AbFile"))
    (list (lambda ( l_xslPath l_xmlPath) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_translate_2 this (jm_getPath_0 l_xslPath) (jm_getPath_0 l_xmlPath)))))) (list "L:AbPath" "L:AbPath"))
    (list (lambda ( l_xsltFilePath l_xmlFilePath) 
  (let (l_outputStream)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (cl-return-from jreturn (JR.toString (jm_translate_3 (XslHelper.jm_getInstance_0) (StreamSource.jnew_1 l_xsltFilePath) (StreamSource.jnew_1 l_xmlFilePath) (StreamResult.jnew_1 l_outputStream))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S" "S"))) l_xslFile l_xmlFile))

    
    

(JR.classPackage "AbXslHelper" "org.allbinary.data.tree.dom")

