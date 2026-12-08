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
;;;; package admin.taghelpers

(defclass DownloadItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote DownloadItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar DownloadItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun DownloadItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq DownloadItemsHelperFactory.jcell_CLASSNAME :jnone) (setq DownloadItemsHelperFactory.jcell_CLASSNAME nil) (setq DownloadItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.DownloadItemsHelper"))
  DownloadItemsHelperFactory.jcell_CLASSNAME)
(defun DownloadItemsHelperFactory.jset_CLASSNAME (value) (setq DownloadItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter DownloadItemsHelperFactory.jstatic_CLASSNAME DownloadItemsHelperFactory.jset_CLASSNAME)

(defvar DownloadItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun DownloadItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq DownloadItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq DownloadItemsHelperFactory.jcell_FACTORYNAME nil) (setq DownloadItemsHelperFactory.jcell_FACTORYNAME "DownloadItemsHelperFactory"))
  DownloadItemsHelperFactory.jcell_FACTORYNAME)
(defun DownloadItemsHelperFactory.jset_FACTORYNAME (value) (setq DownloadItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter DownloadItemsHelperFactory.jstatic_FACTORYNAME DownloadItemsHelperFactory.jset_FACTORYNAME)

    
(defun DownloadItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'DownloadItemsHelperFactory)))
    (DownloadItemsHelperFactory.jinit_0 this)
    this))

(defun DownloadItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this DownloadItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (DownloadItemsHelperFactory.jstatic_FACTORYNAME) (DownloadItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "DownloadItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "DownloadItemsHelperFactory" "admin.taghelpers")

