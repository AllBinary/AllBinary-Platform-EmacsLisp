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
;;;; package org.allbinary.data.tree.dom

(defclass URIResolverStrings (JObject)
  ((f_IMPORT_URL :initform nil)
   (f_ATTEMPT :initform nil)
   (f_BASE :initform nil)
   (f_NEW_PATH :initform nil)
   (f_NOTE :initform nil)
   (f_URL_GLOBAL :initform nil)
   (f_REQUIRED_EXTENSION :initform nil)
   (f_RESOLVE :initform nil)))

(defvar URIResolverStrings.jcell_instance :jnone)
(defun URIResolverStrings.jstatic_instance ()
  (when (eq URIResolverStrings.jcell_instance :jnone) (setq URIResolverStrings.jcell_instance nil) (setq URIResolverStrings.jcell_instance (URIResolverStrings.jnew_0)))
  URIResolverStrings.jcell_instance)
(defun URIResolverStrings.jset_instance (value) (setq URIResolverStrings.jcell_instance value))
(gv-define-simple-setter URIResolverStrings.jstatic_instance URIResolverStrings.jset_instance)

(defun URIResolverStrings.jnew_0 ()
  (let ((this (make-instance 'URIResolverStrings)))
    (URIResolverStrings.jinit_0 this)
    this))

(defun URIResolverStrings.jinit_0 (this)
    (setf (slot-value this 'f_IMPORT_URL) "/{import url}")
    (setf (slot-value this 'f_ATTEMPT) "attempt to use xsl:import: href=")
    (setf (slot-value this 'f_BASE) (JR.unescape "\\nBase= "))
    (setf (slot-value this 'f_NEW_PATH) (JR.unescape "\\nNew path= "))
    (setf (slot-value this 'f_NOTE) (JR.unescape "\\nNote: "))
    (setf (slot-value this 'f_URL_GLOBAL) " is a urlglobal")
    (setf (slot-value this 'f_REQUIRED_EXTENSION) (JR.unescape "\\nRequired Extension: "))
    (setf (slot-value this 'f_RESOLVE) "resolve")
  this)

    
(defun URIResolverStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (URIResolverStrings.jstatic_instance)))))


(JR.classPackage "URIResolverStrings" "org.allbinary.data.tree.dom")

