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
;;;; package org.allbinary.logic.visual.theme

(defclass ThemeInterface (JObject)
  ())

(JR.registerInterfaces (quote ThemeInterface) (quote (TableMappingInterface )))

(defun ThemeInterface.jnew_0 ()
  (let ((this (make-instance 'ThemeInterface)))
    (ThemeInterface.jinit_0 this)
    this))

(defun ThemeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this ThemeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this ThemeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPath")))

    
(unless (fboundp 'jm_getPreviewImageName_0) (cl-defgeneric jm_getPreviewImageName_0 (this)))
(cl-defmethod jm_getPreviewImageName_0 ((this ThemeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPreviewImageName")))

    
(unless (fboundp 'jm_getPreviewImagePath_0) (cl-defgeneric jm_getPreviewImagePath_0 (this)))
(cl-defmethod jm_getPreviewImagePath_0 ((this ThemeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPreviewImagePath")))
(JR.inheritStatics "ThemeInterface" "TableMappingInterface")


(JR.classPackage "ThemeInterface" "org.allbinary.logic.visual.theme")

