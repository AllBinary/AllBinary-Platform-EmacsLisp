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
;;;; package org.allbinary.media.audio

(defclass Sound (JObject)
  ((f_resource :initform nil)
   (f_player :initform nil)))

(JR.registerInterfaces (quote Sound) (quote (SoundInterface Runnable )))

    
(defun Sound.jnew_1 (l_resource)
  (let ((this (make-instance 'Sound)))
    (Sound.jinit_1 this l_resource)
    this))

(defun Sound.jinit_1 (this l_resource)
    
    (setf (slot-value this 'f_player) (NoPlayer.jstatic_NO_PLAYER))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resource) l_resource)))
  this)

    
(unless (fboundp 'jm_getResource_0) (cl-defgeneric jm_getResource_0 (this)))
(cl-defmethod jm_getResource_0 ((this Sound))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resource)))))

    
(unless (fboundp 'jm_getPlayerP_0) (cl-defgeneric jm_getPlayerP_0 (this)))
(cl-defmethod jm_getPlayerP_0 ((this Sound))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_player)))))

    
(unless (fboundp 'jm_setPlayerP_1) (cl-defgeneric jm_setPlayerP_1 (this p1)))
(cl-defmethod jm_setPlayerP_1 ((this Sound) l_player)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_player) l_player))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this Sound))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDuration_0) (cl-defgeneric jm_getDuration_0 (this)))
(cl-defmethod jm_getDuration_0 ((this Sound))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this Sound))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_start_0 (JR.lexicalField this 'f_player))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_put_3 (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "Sound" "SoundInterface")
(JR.inheritStatics "Sound" "Runnable")


(JR.classPackage "Sound" "org.allbinary.media.audio")

