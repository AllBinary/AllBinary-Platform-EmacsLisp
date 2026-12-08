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

(defclass DownloadItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote DownloadItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar DownloadItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun DownloadItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq DownloadItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq DownloadItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq DownloadItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.DownloadItemsRequestHelper"))
  DownloadItemsRequestHelperFactory.jcell_CLASSNAME)
(defun DownloadItemsRequestHelperFactory.jset_CLASSNAME (value) (setq DownloadItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter DownloadItemsRequestHelperFactory.jstatic_CLASSNAME DownloadItemsRequestHelperFactory.jset_CLASSNAME)

(defvar DownloadItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq DownloadItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq DownloadItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq DownloadItemsRequestHelperFactory.jcell_FACTORYNAME "DownloadItemsRequestHelperFactory"))
  DownloadItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun DownloadItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq DownloadItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME DownloadItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun DownloadItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'DownloadItemsRequestHelperFactory)))
    (DownloadItemsRequestHelperFactory.jinit_0 this)
    this))

(defun DownloadItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this DownloadItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME) (DownloadItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "DownloadItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "DownloadItemsRequestHelperFactory" "admin.taghelpers")

