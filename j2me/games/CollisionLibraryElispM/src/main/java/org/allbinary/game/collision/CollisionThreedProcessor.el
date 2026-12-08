;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.collision

(defclass CollisionThreedProcessor (CollisionProcessor)
  ())

(defun CollisionThreedProcessor.jnew_0 ()
  (let ((this (make-instance 'CollisionThreedProcessor)))
    (CollisionThreedProcessor.jinit_0 this)
    this))

(defun CollisionThreedProcessor.jinit_0 (this)
  (JR.superInit "CollisionProcessor" 0 this)
  this)

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollisionThreedProcessor) l_myLayer l_myLayer2)
  (if (or (and l_myLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_myLayer 'AllBinaryLayer))) (and l_myLayer2 (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_myLayer2 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (or (or (or (or (or (>= (jm_getXP_0 l_myLayer2) (jm_getX2_0 l_myLayer)) (>= (jm_getYP_0 l_myLayer2) (jm_getY2_0 l_myLayer))) (<= (jm_getX2_0 l_myLayer2) (jm_getXP_0 l_myLayer))) (<= (jm_getY2_0 l_myLayer2) (jm_getYP_0 l_myLayer))) (< (jm_getZP_0 l_myLayer2) (jm_getZ2_0 l_myLayer))) (> (jm_getZ2_0 l_myLayer2) (jm_getZP_0 l_myLayer)))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t)))))))
(JR.inheritStatics "CollisionThreedProcessor" "CollisionProcessor")


(JR.classPackage "CollisionThreedProcessor" "org.allbinary.game.collision")

