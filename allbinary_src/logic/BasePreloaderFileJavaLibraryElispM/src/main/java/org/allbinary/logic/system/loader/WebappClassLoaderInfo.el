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
;;;; package org.allbinary.logic.system.loader

(defclass WebappClassLoaderInfo (JObject)
  ())

(defvar WebappClassLoaderInfo.jcell_classLoader :jnone)
(defun WebappClassLoaderInfo.jstatic_classLoader ()
  (when (eq WebappClassLoaderInfo.jcell_classLoader :jnone) (setq WebappClassLoaderInfo.jcell_classLoader nil) (setq WebappClassLoaderInfo.jcell_classLoader (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  WebappClassLoaderInfo.jcell_classLoader)
(defun WebappClassLoaderInfo.jset_classLoader (value) (setq WebappClassLoaderInfo.jcell_classLoader value))
(gv-define-simple-setter WebappClassLoaderInfo.jstatic_classLoader WebappClassLoaderInfo.jset_classLoader)

    
(defun WebappClassLoaderInfo.jnew_0 ()
  (let ((this (make-instance 'WebappClassLoaderInfo)))
    (WebappClassLoaderInfo.jinit_0 this)
    this))

(defun WebappClassLoaderInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun WebappClassLoaderInfo.jm_setLoader_1 (l_classLoader)
  (let ()
    (cl-block jreturn
        (setf (WebappClassLoaderInfo.jstatic_classLoader) l_classLoader))))

    
(defun WebappClassLoaderInfo.jm_getLoader_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WebappClassLoaderInfo.jstatic_classLoader)))))


(JR.classPackage "WebappClassLoaderInfo" "org.allbinary.logic.system.loader")

