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
;;;; package org.allbinary.logic.control.contraints.display.browser

(defclass DisplayInBrowserContraintsInterface (JObject)
  ())

(defun DisplayInBrowserContraintsInterface.jnew_0 ()
  (let ((this (make-instance 'DisplayInBrowserContraintsInterface)))
    (DisplayInBrowserContraintsInterface.jinit_0 this)
    this))

(defun DisplayInBrowserContraintsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isMountable_0) (cl-defgeneric jm_isMountable_0 (this)))
(cl-defmethod jm_isMountable_0 ((this DisplayInBrowserContraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isMountable")))

    
(unless (fboundp 'jm_isFrameable_0) (cl-defgeneric jm_isFrameable_0 (this)))
(cl-defmethod jm_isFrameable_0 ((this DisplayInBrowserContraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isFrameable")))

    
(unless (fboundp 'jm_isQuickFrameable_0) (cl-defgeneric jm_isQuickFrameable_0 (this)))
(cl-defmethod jm_isQuickFrameable_0 ((this DisplayInBrowserContraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isQuickFrameable")))

    
(unless (fboundp 'jm_setMountable_1) (cl-defgeneric jm_setMountable_1 (this p1)))
(cl-defmethod jm_setMountable_1 ((this DisplayInBrowserContraintsInterface) l_canBeMounted)
  (JR.throw (JR.newException "AbstractMethodError" "setMountable")))

    
(unless (fboundp 'jm_setFrameable_1) (cl-defgeneric jm_setFrameable_1 (this p1)))
(cl-defmethod jm_setFrameable_1 ((this DisplayInBrowserContraintsInterface) l_canBeFramed)
  (JR.throw (JR.newException "AbstractMethodError" "setFrameable")))

    
(unless (fboundp 'jm_setQuickFrameable_1) (cl-defgeneric jm_setQuickFrameable_1 (this p1)))
(cl-defmethod jm_setQuickFrameable_1 ((this DisplayInBrowserContraintsInterface) l_canBeQuickFramed)
  (JR.throw (JR.newException "AbstractMethodError" "setQuickFrameable")))

    
(unless (fboundp 'jm_setMountedLink_1) (cl-defgeneric jm_setMountedLink_1 (this p1)))
(cl-defmethod jm_setMountedLink_1 ((this DisplayInBrowserContraintsInterface) l_mountedLink)
  (JR.throw (JR.newException "AbstractMethodError" "setMountedLink")))

    
(unless (fboundp 'jm_getMountedLink_0) (cl-defgeneric jm_getMountedLink_0 (this)))
(cl-defmethod jm_getMountedLink_0 ((this DisplayInBrowserContraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMountedLink")))


(JR.classPackage "DisplayInBrowserContraintsInterface" "org.allbinary.logic.control.contraints.display.browser")

