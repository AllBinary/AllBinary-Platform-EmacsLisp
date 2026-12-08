;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass RTSInterface (JObject)
  ())

(defun RTSInterface.jnew_0 ()
  (let ((this (make-instance 'RTSInterface)))
    (RTSInterface.jinit_0 this)
    this))

(defun RTSInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (cl-defgeneric jm_isSelfUpgradeable_0 (this)))
(cl-defmethod jm_isSelfUpgradeable_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isSelfUpgradeable")))

    
(unless (fboundp 'jm_isCompleted_0) (cl-defgeneric jm_isCompleted_0 (this)))
(cl-defmethod jm_isCompleted_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isCompleted")))

    
(unless (fboundp 'jm_getPercentComplete_0) (cl-defgeneric jm_getPercentComplete_0 (this)))
(cl-defmethod jm_getPercentComplete_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPercentComplete")))

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLevel")))

    
(unless (fboundp 'jm_getMaxLevel_0) (cl-defgeneric jm_getMaxLevel_0 (this)))
(cl-defmethod jm_getMaxLevel_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxLevel")))

    
(unless (fboundp 'jm_getCost_0) (cl-defgeneric jm_getCost_0 (this)))
(cl-defmethod jm_getCost_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCost")))

    
(unless (fboundp 'jm_downgrade_0) (cl-defgeneric jm_downgrade_0 (this)))
(cl-defmethod jm_downgrade_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "downgrade")))

    
(unless (fboundp 'jm_getDowngradeCost_0) (cl-defgeneric jm_getDowngradeCost_0 (this)))
(cl-defmethod jm_getDowngradeCost_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDowngradeCost")))

    
(unless (fboundp 'jm_isDowngradeable_0) (cl-defgeneric jm_isDowngradeable_0 (this)))
(cl-defmethod jm_isDowngradeable_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDowngradeable")))

    
(unless (fboundp 'jm_getUpgradeCost_0) (cl-defgeneric jm_getUpgradeCost_0 (this)))
(cl-defmethod jm_getUpgradeCost_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUpgradeCost")))

    
(unless (fboundp 'jm_isUpgradeable_0) (cl-defgeneric jm_isUpgradeable_0 (this)))
(cl-defmethod jm_isUpgradeable_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isUpgradeable")))

    
(unless (fboundp 'jm_upgrade_0) (cl-defgeneric jm_upgrade_0 (this)))
(cl-defmethod jm_upgrade_0 ((this RTSInterface))
  (JR.throw (JR.newException "AbstractMethodError" "upgrade")))


(JR.classPackage "RTSInterface" "org.allbinary.game.layer")

