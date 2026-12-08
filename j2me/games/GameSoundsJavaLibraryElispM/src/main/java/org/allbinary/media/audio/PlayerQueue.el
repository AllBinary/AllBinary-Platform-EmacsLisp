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

(defclass PlayerQueue (JObject)
  ((f_commonStrings :initform nil)
   (f_list :initform nil)
   (f_max :initform 0)))

(defvar PlayerQueue.jcell_TOTAL :jnone)
(defun PlayerQueue.jstatic_TOTAL ()
  (when (eq PlayerQueue.jcell_TOTAL :jnone) (setq PlayerQueue.jcell_TOTAL nil) (setq PlayerQueue.jcell_TOTAL "Sounds In Queue: "))
  PlayerQueue.jcell_TOTAL)
(defun PlayerQueue.jset_TOTAL (value) (setq PlayerQueue.jcell_TOTAL value))
(gv-define-simple-setter PlayerQueue.jstatic_TOTAL PlayerQueue.jset_TOTAL)

    
(defun PlayerQueue.jnew_1 (l_max)
  (let ((this (make-instance 'PlayerQueue)))
    (PlayerQueue.jinit_1 this l_max)
    this))

(defun PlayerQueue.jinit_1 (this l_max)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_max) l_max)))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PlayerQueue) l_sound)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_sound))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_list) l_sound)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this PlayerQueue))
  (let (l_sound l_played l_resource)
    (cl-block jreturn
        (setf l_sound (NoSound.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_played nil)
            (if (> (jm_size_0 (JR.lexicalField this 'f_list)) 0)
                (progn
                (setf l_sound (jm_removeAt_1 (JR.lexicalField this 'f_list) 0))
                (if (not (null l_sound))
                    (progn
                    (jm_start_0 (jm_getPlayerP_0 l_sound))))
                (cl-block jbreak (while (> (jm_size_0 (JR.lexicalField this 'f_list)) (JR.lexicalField this 'f_max))
                        (cl-block jcontinue
                    (jm_removeAt_1 (JR.lexicalField this 'f_list) 0))))
                (setf l_played t)))
            (cl-return-from jreturn l_played)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_resource (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (not (null l_sound))
                (progn
                (setf l_resource (jm_getResource_0 l_sound))))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL)) l_resource)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this PlayerQueue))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PlayerQueue))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (PlayerQueue.jstatic_TOTAL)) (jm_size_0 (JR.lexicalField this 'f_list))))))))


(JR.classPackage "PlayerQueue" "org.allbinary.media.audio")

