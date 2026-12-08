;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.util

;ArkTs does not have this.  So this is for the ArkTs build.
(defclass EnumerationUtil (JObject)
  ())

(defvar EnumerationUtil.jcell_instance :jnone)
(defun EnumerationUtil.jstatic_instance ()
  (when (eq EnumerationUtil.jcell_instance :jnone) (setq EnumerationUtil.jcell_instance nil) (setq EnumerationUtil.jcell_instance (EnumerationUtil.jnew_0)))
  EnumerationUtil.jcell_instance)
(defun EnumerationUtil.jset_instance (value) (setq EnumerationUtil.jcell_instance value))
(gv-define-simple-setter EnumerationUtil.jstatic_instance EnumerationUtil.jset_instance)

(defun EnumerationUtil.jnew_0 ()
  (let ((this (make-instance 'EnumerationUtil)))
    (EnumerationUtil.jinit_0 this)
    this))

(defun EnumerationUtil.jinit_0 (this)
  this)

    
(defun EnumerationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EnumerationUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_hasMoreElements_1) (cl-defgeneric jm_hasMoreElements_1 (this p1)))
(cl-defmethod jm_hasMoreElements_1 ((this EnumerationUtil) l_enumeration)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_hasMoreElements_0 l_enumeration)))))

    
(unless (fboundp 'jm_nextElement_1) (cl-defgeneric jm_nextElement_1 (this p1)))
(cl-defmethod jm_nextElement_1 ((this EnumerationUtil) l_enumeration)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_nextElement_0 l_enumeration)))))

    
(unless (fboundp 'jm_getAsArray_1) (cl-defgeneric jm_getAsArray_1 (this p1)))
(cl-defmethod jm_getAsArray_1 ((this EnumerationUtil) l_enumeration)
  (let (l_basicArrayList)
    (cl-block jreturn
        (setf l_basicArrayList (BasicArrayListD.jnew_0))
        (cl-block jbreak (while (jm_hasMoreElements_1 this l_enumeration)
                (cl-block jcontinue
            (jm_add_1 l_basicArrayList (jm_nextElement_1 this l_enumeration)))))
        (cl-return-from jreturn (jm_toArray_0 l_basicArrayList)))))


(JR.classPackage "EnumerationUtil" "org.allbinary.util")

