;;; -*- lexical-binding: t; -*-
;;;; 
;;;; To change this license header, choose License Headers in Project Properties. 
;;;; To change this template file, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game

(defclass ChallengerInterface (JObject)
  ())

(defun ChallengerInterface.jnew_0 ()
  (let ((this (make-instance 'ChallengerInterface)))
    (ChallengerInterface.jinit_0 this)
    this))

(defun ChallengerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setWinner_1) (cl-defgeneric jm_setWinner_1 (this p1)))
(cl-defmethod jm_setWinner_1 ((this ChallengerInterface) l_isWinner)
  (JR.throw (JR.newException "AbstractMethodError" "setWinner")))


(JR.classPackage "ChallengerInterface" "org.allbinary.game")

