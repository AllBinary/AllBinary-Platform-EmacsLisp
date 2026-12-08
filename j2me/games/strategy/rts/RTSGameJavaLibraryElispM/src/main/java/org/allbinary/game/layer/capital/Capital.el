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

(defclass Capital (JObject)
  ((f_value :initform 0)))

    
(defun Capital.jnew_0 ()
  (let ((this (make-instance 'Capital)))
    (Capital.jinit_0 this)
    this))

(defun Capital.jinit_0 (this)
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTotalMoney_0) (cl-defgeneric jm_getTotalMoney_0 (this)))
(cl-defmethod jm_getTotalMoney_0 ((this Capital))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_removeMoney_1) (cl-defgeneric jm_removeMoney_1 (this p1)))
(cl-defmethod jm_removeMoney_1 ((this Capital) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) (JR.i32 (- (JR.lexicalField this 'f_value) l_points))))))

    
(unless (fboundp 'jm_addMoney_1) (cl-defgeneric jm_addMoney_1 (this p1)))
(cl-defmethod jm_addMoney_1 ((this Capital) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) (JR.i32 (+ (JR.lexicalField this 'f_value) l_points))))))


(JR.classPackage "Capital" "org.allbinary.game.layer.capital")

