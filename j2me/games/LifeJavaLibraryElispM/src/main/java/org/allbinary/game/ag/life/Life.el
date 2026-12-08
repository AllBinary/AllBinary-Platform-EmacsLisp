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

(defclass Life (JObject)
  ((f_lives :initform 0)
   (f_startLives :initform 0)
   (f_maxlives :initform 0)))

(JR.registerInterfaces (quote Life) (quote (LifeInterface )))

(defvar Life.jcell_NO_LIFE :jnone)
(defun Life.jstatic_NO_LIFE ()
  (when (eq Life.jcell_NO_LIFE :jnone) (setq Life.jcell_NO_LIFE nil) (setq Life.jcell_NO_LIFE (Life.jm_createLife_0)))
  Life.jcell_NO_LIFE)
(defun Life.jset_NO_LIFE (value) (setq Life.jcell_NO_LIFE value))
(gv-define-simple-setter Life.jstatic_NO_LIFE Life.jset_NO_LIFE)

    
(defun Life.jm_createLife_0 ()
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (Life.jnew_2 (JR.i16 0) (JR.i16 0)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun Life.jnew_2 (l_lives l_maxlives)
  (let ((this (make-instance 'Life)))
    (Life.jinit_2 this l_lives l_maxlives)
    this))

(defun Life.jinit_2 (this l_lives l_maxlives)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxlives) l_maxlives)
        (if (> l_lives (JR.lexicalField this 'f_maxlives))
            (progn
            (JR.throw (JR.newException "Exception" "To Many Lives"))))
        (setf (JR.lexicalField this 'f_lives) l_lives)
        (setf (JR.lexicalField this 'f_startLives) l_lives)))
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this Life))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lives)))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this Life) l_lives)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lives) l_lives))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this Life))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lives) (JR.lexicalField this 'f_startLives)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this Life) l_lives)
  (let ()
    (cl-block jreturn
        (if (not (jm_reachedLimit_0 this))
            (progn
            (if (<= (JR.i32 (+ (JR.lexicalField this 'f_lives) l_lives)) (JR.i32 (jm_getMaxlives_0 this)))
                (progn
                (setf (JR.lexicalField this 'f_lives) (JR.i16 (JR.i32 (+ (JR.lexicalField this 'f_lives) l_lives)))))
                (progn
                (setf (JR.lexicalField this 'f_lives) (jm_getMaxlives_0 this)))))))))

    
(unless (fboundp 'jm_isAlive_0) (cl-defgeneric jm_isAlive_0 (this)))
(cl-defmethod jm_isAlive_0 ((this Life))
  (let ()
    (cl-block jreturn
        (if (<= (JR.i32 (JR.lexicalField this 'f_lives)) 0)
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_getMaxlives_0) (cl-defgeneric jm_getMaxlives_0 (this)))
(cl-defmethod jm_getMaxlives_0 ((this Life))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxlives)))))

    
(unless (fboundp 'jm_reachedLimit_0) (cl-defgeneric jm_reachedLimit_0 (this)))
(cl-defmethod jm_reachedLimit_0 ((this Life))
  (let ()
    (cl-block jreturn
        (if (or (> (JR.lexicalField this 'f_lives) (JR.lexicalField this 'f_maxlives)) (< (JR.i32 (JR.lexicalField this 'f_lives)) 0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_deaths_1) (cl-defgeneric jm_deaths_1 (this p1)))
(cl-defmethod jm_deaths_1 ((this Life) l_lives)
  (let ()
    (cl-block jreturn
        (if (not (jm_reachedLimit_0 this))
            (progn
            (if (>= (JR.i32 (- (JR.lexicalField this 'f_lives) l_lives)) 0)
                (progn
                (setf (JR.lexicalField this 'f_lives) (JR.i16 (JR.i32 (- (JR.lexicalField this 'f_lives) l_lives)))))
                (progn
                (setf (JR.lexicalField this 'f_lives) 0))))))))

    
(unless (fboundp 'jm_getStartLives_0) (cl-defgeneric jm_getStartLives_0 (this)))
(cl-defmethod jm_getStartLives_0 ((this Life))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startLives)))))

    
(unless (fboundp 'jm_setStartLives_1) (cl-defgeneric jm_setStartLives_1 (this p1)))
(cl-defmethod jm_setStartLives_1 ((this Life) l_startLives)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startLives) l_startLives))))
(JR.inheritStatics "Life" "LifeInterface")


(JR.classPackage "Life" "org.allbinary.game.ag.life")

