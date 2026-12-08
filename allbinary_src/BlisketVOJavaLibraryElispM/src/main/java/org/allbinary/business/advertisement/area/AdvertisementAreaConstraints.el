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
;;;; package org.allbinary.business.advertisement.area

(defclass AdvertisementAreaConstraints (JObject)
  ((f_displayInBrowserContraintsInterface :initform nil)
   (f_twoDimensionConstraintsInterface :initform nil)))

(JR.registerInterfaces (quote AdvertisementAreaConstraints) (quote (AdvertisementAreaConstraintsInterface )))

    
(defun AdvertisementAreaConstraints.jnew_1 (l_document)
  (let ((this (make-instance 'AdvertisementAreaConstraints)))
    (AdvertisementAreaConstraints.jinit_1 this l_document)
    this))

(defun AdvertisementAreaConstraints.jinit_1 (this l_document)
    
    
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNode_2 (slot-value (AdvertisementAreaData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_document)))
        (setf (JR.lexicalField this 'f_displayInBrowserContraintsInterface) (DisplayInBrowserContraints.jnew_1 l_node))
        (setf (JR.lexicalField this 'f_twoDimensionConstraintsInterface) (TwoDimensionalConstraint.jnew_1 l_node))))
  this)

    
(unless (fboundp 'jm_setDisplayInBrowserContraints_1) (cl-defgeneric jm_setDisplayInBrowserContraints_1 (this p1)))
(cl-defmethod jm_setDisplayInBrowserContraints_1 ((this AdvertisementAreaConstraints) l_displayInBrowserContraintsInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_displayInBrowserContraintsInterface) l_displayInBrowserContraintsInterface))))

    
(unless (fboundp 'jm_getTwoDimensionContraints_1) (cl-defgeneric jm_getTwoDimensionContraints_1 (this p1)))
(cl-defmethod jm_getTwoDimensionContraints_1 ((this AdvertisementAreaConstraints) l_twoDimensionConstraintsInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_twoDimensionConstraintsInterface) l_twoDimensionConstraintsInterface))))

    
(unless (fboundp 'jm_getDisplayInBrowserContraints_0) (cl-defgeneric jm_getDisplayInBrowserContraints_0 (this)))
(cl-defmethod jm_getDisplayInBrowserContraints_0 ((this AdvertisementAreaConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_displayInBrowserContraintsInterface)))))

    
(unless (fboundp 'jm_getTwoDimensionContraints_0) (cl-defgeneric jm_getTwoDimensionContraints_0 (this)))
(cl-defmethod jm_getTwoDimensionContraints_0 ((this AdvertisementAreaConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_twoDimensionConstraintsInterface)))))
(JR.inheritStatics "AdvertisementAreaConstraints" "AdvertisementAreaConstraintsInterface")


(JR.classPackage "AdvertisementAreaConstraints" "org.allbinary.business.advertisement.area")

