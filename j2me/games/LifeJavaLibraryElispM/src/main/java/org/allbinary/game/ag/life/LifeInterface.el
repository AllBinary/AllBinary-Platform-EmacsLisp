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
;;;; package org.allbinary.game.ag.life

(defclass LifeInterface (JObject)
  ())

(defun LifeInterface.jnew_0 ()
  (let ((this (make-instance 'LifeInterface)))
    (LifeInterface.jinit_0 this)
    this))

(defun LifeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this LifeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this LifeInterface) l_lives)
  (JR.throw (JR.newException "AbstractMethodError" "set")))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this LifeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "reset")))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this LifeInterface) l_lives)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_deaths_1) (cl-defgeneric jm_deaths_1 (this p1)))
(cl-defmethod jm_deaths_1 ((this LifeInterface) l_lives)
  (JR.throw (JR.newException "AbstractMethodError" "deaths")))

    
(unless (fboundp 'jm_getMaxlives_0) (cl-defgeneric jm_getMaxlives_0 (this)))
(cl-defmethod jm_getMaxlives_0 ((this LifeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxlives")))

    
(unless (fboundp 'jm_isAlive_0) (cl-defgeneric jm_isAlive_0 (this)))
(cl-defmethod jm_isAlive_0 ((this LifeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isAlive")))


(JR.classPackage "LifeInterface" "org.allbinary.game.ag.life")

