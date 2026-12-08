;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.collision

(defclass CollisionProcessor (JObject)
  ())

(defun CollisionProcessor.jnew_0 ()
  (let ((this (make-instance 'CollisionProcessor)))
    (CollisionProcessor.jinit_0 this)
    this))

(defun CollisionProcessor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollisionProcessor) l_myLayer l_myLayer2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "CollisionProcessor" "org.allbinary.game.collision")

