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
;;;; package org.allbinary.business.user.commerce.inventory.item.option

(defclass XmlOptionItemData (JObject)
  ())

(defvar XmlOptionItemData.jcell_XML_FILE_STATUS :jnone)
(defun XmlOptionItemData.jstatic_XML_FILE_STATUS ()
  (when (eq XmlOptionItemData.jcell_XML_FILE_STATUS :jnone) (setq XmlOptionItemData.jcell_XML_FILE_STATUS nil) (setq XmlOptionItemData.jcell_XML_FILE_STATUS "XMLOPTIONITEM_XML_FILE_STATUS"))
  XmlOptionItemData.jcell_XML_FILE_STATUS)
(defun XmlOptionItemData.jset_XML_FILE_STATUS (value) (setq XmlOptionItemData.jcell_XML_FILE_STATUS value))
(gv-define-simple-setter XmlOptionItemData.jstatic_XML_FILE_STATUS XmlOptionItemData.jset_XML_FILE_STATUS)

(defvar XmlOptionItemData.jcell_OPTION_XML_FILE :jnone)
(defun XmlOptionItemData.jstatic_OPTION_XML_FILE ()
  (when (eq XmlOptionItemData.jcell_OPTION_XML_FILE :jnone) (setq XmlOptionItemData.jcell_OPTION_XML_FILE nil) (setq XmlOptionItemData.jcell_OPTION_XML_FILE "XMLOPTIONITEM_OPTION_XML_FILE"))
  XmlOptionItemData.jcell_OPTION_XML_FILE)
(defun XmlOptionItemData.jset_OPTION_XML_FILE (value) (setq XmlOptionItemData.jcell_OPTION_XML_FILE value))
(gv-define-simple-setter XmlOptionItemData.jstatic_OPTION_XML_FILE XmlOptionItemData.jset_OPTION_XML_FILE)

(defun XmlOptionItemData.jnew_0 ()
  (let ((this (make-instance 'XmlOptionItemData)))
    (XmlOptionItemData.jinit_0 this)
    this))

(defun XmlOptionItemData.jinit_0 (this)
  this)


(JR.classPackage "XmlOptionItemData" "org.allbinary.business.user.commerce.inventory.item.option")

