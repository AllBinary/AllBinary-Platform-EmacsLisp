;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.game.layer.capital

(defclass HudCapital (Capital)
  ((f_capitalGraphic :initform nil)))

    
(defun HudCapital.jnew_1 (l_moneyGraphic)
  (let ((this (make-instance 'HudCapital)))
    (HudCapital.jinit_1 this l_moneyGraphic)
    this))

(defun HudCapital.jinit_1 (this l_moneyGraphic)
  (JR.superInit "Capital" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_capitalGraphic) l_moneyGraphic)))
  this)

    
(unless (fboundp 'jm_removeMoney_1) (cl-defgeneric jm_removeMoney_1 (this p1)))
(cl-defmethod jm_removeMoney_1 ((this HudCapital) l_points)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Capital) (function jm_removeMoney_1) this l_points)
        (jm_reduce_1 (JR.lexicalField this 'f_capitalGraphic) l_points))))

    
(unless (fboundp 'jm_getTotalMoney_0) (cl-defgeneric jm_getTotalMoney_0 (this)))
(cl-defmethod jm_getTotalMoney_0 ((this HudCapital))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_0 (JR.lexicalField this 'f_capitalGraphic))))))

    
(unless (fboundp 'jm_addMoney_1) (cl-defgeneric jm_addMoney_1 (this p1)))
(cl-defmethod jm_addMoney_1 ((this HudCapital) l_points)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Capital) (function jm_addMoney_1) this l_points)
        (jm_add_1 (JR.lexicalField this 'f_capitalGraphic) l_points))))
(JR.inheritStatics "HudCapital" "Capital")


(JR.classPackage "HudCapital" "org.allbinary.game.layer.capital")

