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

(defclass CanvasUtil (JObject)
  ())

    
(defun CanvasUtil.jnew_0 ()
  (let ((this (make-instance 'CanvasUtil)))
    (CanvasUtil.jinit_0 this)
    this))

(defun CanvasUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CanvasUtil.jm_getKeyName_1 (l_key)
  (let (l_commonPhoneStrings)
    (cl-block jreturn
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (if (= l_key (Canvas.jstatic_UP))
            (progn
            (cl-return-from jreturn (slot-value l_commonPhoneStrings 'f_UP)))
            (if (= l_key (Canvas.jstatic_DOWN))
            (progn
            (cl-return-from jreturn (slot-value l_commonPhoneStrings 'f_DOWN)))
            (if (= l_key (Canvas.jstatic_RIGHT))
            (progn
            (cl-return-from jreturn (slot-value l_commonPhoneStrings 'f_RIGHT)))
            (if (= l_key (Canvas.jstatic_LEFT))
            (progn
            (cl-return-from jreturn (slot-value l_commonPhoneStrings 'f_LEFT)))
            (if (= l_key (Canvas.jstatic_FIRE))
            (progn
            (cl-return-from jreturn (slot-value l_commonPhoneStrings 'f_FIRE))))))))
        (cl-return-from jreturn "UNKNOWN KEY"))))


(JR.classPackage "CanvasUtil" "org.allbinary.game.displayable.canvas")

