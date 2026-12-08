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
;;;; package taghelpers

(defclass ViewHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote ViewHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar ViewHelperFactory.jcell_CLASSNAME :jnone)
(defun ViewHelperFactory.jstatic_CLASSNAME ()
  (when (eq ViewHelperFactory.jcell_CLASSNAME :jnone) (setq ViewHelperFactory.jcell_CLASSNAME nil) (setq ViewHelperFactory.jcell_CLASSNAME "taghelpers.ViewHelper"))
  ViewHelperFactory.jcell_CLASSNAME)
(defun ViewHelperFactory.jset_CLASSNAME (value) (setq ViewHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter ViewHelperFactory.jstatic_CLASSNAME ViewHelperFactory.jset_CLASSNAME)

(defvar ViewHelperFactory.jcell_FACTORYNAME :jnone)
(defun ViewHelperFactory.jstatic_FACTORYNAME ()
  (when (eq ViewHelperFactory.jcell_FACTORYNAME :jnone) (setq ViewHelperFactory.jcell_FACTORYNAME nil) (setq ViewHelperFactory.jcell_FACTORYNAME "taghelpers.ViewHelperFactory"))
  ViewHelperFactory.jcell_FACTORYNAME)
(defun ViewHelperFactory.jset_FACTORYNAME (value) (setq ViewHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter ViewHelperFactory.jstatic_FACTORYNAME ViewHelperFactory.jset_FACTORYNAME)

    
(defun ViewHelperFactory.jnew_0 ()
  (let ((this (make-instance 'ViewHelperFactory)))
    (ViewHelperFactory.jinit_0 this)
    this))

(defun ViewHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this ViewHelperFactory) l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (ViewHelperFactory.jstatic_FACTORYNAME) (ViewHelperFactory.jstatic_CLASSNAME) l_propertiesHashMap l_pageContext)))))
(JR.inheritStatics "ViewHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "ViewHelperFactory" "taghelpers")

