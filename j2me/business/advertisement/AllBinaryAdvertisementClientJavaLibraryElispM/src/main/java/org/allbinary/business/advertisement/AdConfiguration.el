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
;;;; package org.allbinary.business.advertisement

(defclass AdConfiguration (JObject)
  ((f_INNERACTIVE :initform nil)
   (f_LEADBOLT :initform nil)
   (f_ADMOB :initform nil)))

    
(defun AdConfiguration.jnew_1 (l_advertIdArray)
  (let ((this (make-instance 'AdConfiguration)))
    (AdConfiguration.jinit_1 this l_advertIdArray)
    this))

(defun AdConfiguration.jinit_1 (this l_advertIdArray)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_INNERACTIVE) (aref l_advertIdArray 0))
        (setf (JR.lexicalField this 'f_ADMOB) (aref l_advertIdArray 1))
        (setf (JR.lexicalField this 'f_LEADBOLT) (aref l_advertIdArray 2))))
  this)

    
(unless (fboundp 'jm_getValidAdSpots_0) (cl-defgeneric jm_getValidAdSpots_0 (this)))
(cl-defmethod jm_getValidAdSpots_0 ((this AdConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this AdConfiguration) l_gameState)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processDemo_1) (cl-defgeneric jm_processDemo_1 (this p1)))
(cl-defmethod jm_processDemo_1 ((this AdConfiguration) l_state)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setShowAds_0) (cl-defgeneric jm_setShowAds_0 (this)))
(cl-defmethod jm_setShowAds_0 ((this AdConfiguration))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setToggleAds_1) (cl-defgeneric jm_setToggleAds_1 (this p1)))
(cl-defmethod jm_setToggleAds_1 ((this AdConfiguration) l_showAds)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isShowAds_0) (cl-defgeneric jm_isShowAds_0 (this)))
(cl-defmethod jm_isShowAds_0 ((this AdConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "AdConfiguration" "org.allbinary.business.advertisement")

