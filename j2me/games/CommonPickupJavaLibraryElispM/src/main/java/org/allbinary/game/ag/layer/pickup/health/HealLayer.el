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
;;;; package org.allbinary.game.ag.layer.pickup.health

(defclass HealLayer (AllBinaryLayer)
  ())

(JR.registerInterfaces (quote HealLayer) (quote (HealthVisitorInterface )))

    
(defun HealLayer.jnew_0 ()
  (let ((this (make-instance 'HealLayer)))
    (HealLayer.jinit_0 this)
    this))

(defun HealLayer.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (ViewPosition.jm_getInstanceD_0)) nil)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HealLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this HealLayer) l_healthInterface)
  (let ()
    (cl-block jreturn
        (if (jm_isAlive_0 l_healthInterface)
            (progn
            (jm_healMax_0 l_healthInterface))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Heal attempt on dead: Does not currently occur" this "visit"))))))
(JR.inheritStatics "HealLayer" "AllBinaryLayer")
(JR.inheritStatics "HealLayer" "HealthVisitorInterface")


(JR.classPackage "HealLayer" "org.allbinary.game.ag.layer.pickup.health")

