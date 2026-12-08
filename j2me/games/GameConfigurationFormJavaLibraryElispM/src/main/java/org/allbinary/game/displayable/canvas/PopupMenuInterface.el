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
;;;; package org.allbinary.game.displayable.canvas

(defclass PopupMenuInterface (JObject)
  ())

(defun PopupMenuInterface.jnew_0 ()
  (let ((this (make-instance 'PopupMenuInterface)))
    (PopupMenuInterface.jinit_0 this)
    this))

(defun PopupMenuInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_popupMenu_0) (cl-defgeneric jm_popupMenu_0 (this)))
(cl-defmethod jm_popupMenu_0 ((this PopupMenuInterface))
  (JR.throw (JR.newException "AbstractMethodError" "popupMenu")))

    
(unless (fboundp 'jm_closeMenu_0) (cl-defgeneric jm_closeMenu_0 (this)))
(cl-defmethod jm_closeMenu_0 ((this PopupMenuInterface))
  (JR.throw (JR.newException "AbstractMethodError" "closeMenu")))

    
(unless (fboundp 'jm_toggleMenu_0) (cl-defgeneric jm_toggleMenu_0 (this)))
(cl-defmethod jm_toggleMenu_0 ((this PopupMenuInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toggleMenu")))


(JR.classPackage "PopupMenuInterface" "org.allbinary.game.displayable.canvas")

