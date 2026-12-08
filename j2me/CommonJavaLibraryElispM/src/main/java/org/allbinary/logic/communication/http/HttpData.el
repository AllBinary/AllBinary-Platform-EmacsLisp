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
;;;; package org.allbinary.logic.communication.http

(defclass HttpData (JObject)
  ((f_EQUALS :initform nil)
   (f_PARAM_SEP :initform nil)
   (f_URL_PARAM_SEP :initform nil)
   (f_URL_LABEL :initform nil)))

(defvar HttpData.jcell_instance :jnone)
(defun HttpData.jstatic_instance ()
  (when (eq HttpData.jcell_instance :jnone) (setq HttpData.jcell_instance nil) (setq HttpData.jcell_instance (HttpData.jnew_0)))
  HttpData.jcell_instance)
(defun HttpData.jset_instance (value) (setq HttpData.jcell_instance value))
(gv-define-simple-setter HttpData.jstatic_instance HttpData.jset_instance)

    
(defun HttpData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HttpData.jstatic_instance)))))

    
(defun HttpData.jnew_0 ()
  (let ((this (make-instance 'HttpData)))
    (HttpData.jinit_0 this)
    this))

(defun HttpData.jinit_0 (this)
    
    
    
    (setf (slot-value this 'f_URL_LABEL) "Url: ")
  (let (l_commonSeps)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_EQUALS) (slot-value l_commonSeps 'f_EQUALS))
        (setf (JR.lexicalField this 'f_PARAM_SEP) (slot-value l_commonSeps 'f_AMPERSAND))
        (setf (JR.lexicalField this 'f_URL_PARAM_SEP) (slot-value l_commonSeps 'f_QUESTION))))
  this)


(JR.classPackage "HttpData" "org.allbinary.logic.communication.http")

