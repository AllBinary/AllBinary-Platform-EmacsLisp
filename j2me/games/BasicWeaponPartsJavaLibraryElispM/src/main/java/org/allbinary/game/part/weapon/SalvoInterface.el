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
;;;; package org.allbinary.game.part.weapon

(defclass SalvoInterface (JObject)
  ())

(defun SalvoInterface.jnew_0 ()
  (let ((this (make-instance 'SalvoInterface)))
    (SalvoInterface.jinit_0 this)
    this))

(defun SalvoInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this SalvoInterface) l_allbinaryLayerManager l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "process")))

    
(unless (fboundp 'jm_processScore_5) (cl-defgeneric jm_processScore_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processScore_5 ((this SalvoInterface) l_allbinaryLayerManager l_angle l_otherAngle l_weaponProperties l_scoreableInterface)
  (JR.throw (JR.newException "AbstractMethodError" "processScore")))


(JR.classPackage "SalvoInterface" "org.allbinary.game.part.weapon")

