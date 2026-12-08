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

;AndroidMediaMIDPLibrary
(defclass AllBinaryMediaManager (JObject)
  ())

(defvar AllBinaryMediaManager.jcell_THIS :jnone)
(defun AllBinaryMediaManager.jstatic_THIS ()
  (when (eq AllBinaryMediaManager.jcell_THIS :jnone) (setq AllBinaryMediaManager.jcell_THIS nil) (setq AllBinaryMediaManager.jcell_THIS "AllBinaryMediaManagerAndroid"))
  AllBinaryMediaManager.jcell_THIS)
(defun AllBinaryMediaManager.jset_THIS (value) (setq AllBinaryMediaManager.jcell_THIS value))
(gv-define-simple-setter AllBinaryMediaManager.jstatic_THIS AllBinaryMediaManager.jset_THIS)

(defvar AllBinaryMediaManager.jcell_mostUsedTotal :jnone)
(defun AllBinaryMediaManager.jstatic_mostUsedTotal ()
  (when (eq AllBinaryMediaManager.jcell_mostUsedTotal :jnone) (setq AllBinaryMediaManager.jcell_mostUsedTotal 0) (setq AllBinaryMediaManager.jcell_mostUsedTotal 0))
  AllBinaryMediaManager.jcell_mostUsedTotal)
(defun AllBinaryMediaManager.jset_mostUsedTotal (value) (setq AllBinaryMediaManager.jcell_mostUsedTotal value))
(gv-define-simple-setter AllBinaryMediaManager.jstatic_mostUsedTotal AllBinaryMediaManager.jset_mostUsedTotal)

    
(defun AllBinaryMediaManager.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMediaManager)))
    (AllBinaryMediaManager.jinit_0 this)
    this))

(defun AllBinaryMediaManager.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AllBinaryMediaManager.jm_isMuted_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(defun AllBinaryMediaManager.jm_setMuted_1 (l_aMuted)
  (let ()
    (cl-block jreturn nil)))

    
(defun AllBinaryMediaManager.jm_update_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(defun AllBinaryMediaManager.jm_init_1 (l_soundsFactoryInterface)
  (let (l_logUtil l_commonString)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonString (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) (slot-value l_commonString 'f_INIT))
        (AllBinaryMediaManager.jm_shutdown_1 l_soundsFactoryInterface)
        (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) 50 "Media Manager")
        (jm_gc_0 (TsUtil.jm_getInstance_0))
        (jm_init_0 (Sounds.jnew_1 l_soundsFactoryInterface))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_END) (AllBinaryMediaManager.jstatic_THIS) (slot-value l_commonString 'f_INIT)))))

    
(defun AllBinaryMediaManager.jm_shutdown_1 (l_soundsFactoryInterface)
  (let (l_logUtil l_commonString l_soundInterfaceArray l_player l_player2 l_androidMediaPlayerWrapper l_i)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonString (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) "shutdown")
        (if (jm_isInitialized_0 l_soundsFactoryInterface)
            (progn
            (jm_stopAll_0 (Sounds.jnew_1 l_soundsFactoryInterface))
            (setf l_soundInterfaceArray (jm_getSoundInterfaceArray_0 l_soundsFactoryInterface))
            (setf l_player nil)
            (setf l_player2 nil)
            (setf l_androidMediaPlayerWrapper nil)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (length l_soundInterfaceArray))
                    (cl-block jcontinue
                (if (not (null (aref l_soundInterfaceArray l_i)))
                    (progn
                    (setf l_player (jm_getPlayerP_0 (aref l_soundInterfaceArray l_i)))
                    (if (not (null l_player))
                        (progn
                        (setf l_player2 (jm_getPlayerP_0 l_player))
                        (if (JR.instanceOf l_player2 'AndroidMediaPlayerWrapper)
                            (progn
                            (setf l_androidMediaPlayerWrapper l_player2)
                            (jm_waitForMediaPlayer_1 (MediaPlayerUtil.jm_getInstance_0) (jm_getMediaPlayer_0 l_androidMediaPlayerWrapper)))
                            (progn
                            (JR.throw (JR.newException "Exception" (JR.concat "Unknown Property Player: " (JR.className l_player)))))))))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (jm_closeAll_0 (Sounds.jnew_1 l_soundsFactoryInterface))
            (jm_gc_0 (TsUtil.jm_getInstance_0))
            (jm_setInitialized_1 l_soundsFactoryInterface nil)
            (setf (AllBinaryMediaManager.jstatic_mostUsedTotal) 0)))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) "shutdown"))))

    
(defun AllBinaryMediaManager.jm_createPlayer_1 (l_resource)
  (let (l_logUtil)
    (cl-block jreturn
        (setf (AllBinaryMediaManager.jstatic_mostUsedTotal) (JR.i32 (+ (AllBinaryMediaManager.jstatic_mostUsedTotal) 1)))
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND))
            (progn
            (condition-case jcaught (progn
                (cl-return-from jreturn (AndroidMediaPlayerWrapper.jnew_1 l_resource))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 l_logUtil (JR.concat (JR.concat "Could not create AndroidMediaPlayerWrapper using NoPlayer at " (slot-value (CommonLabels.jm_getInstance_0) 'f_TOTAL_LABEL)) (JR.str (AllBinaryMediaManager.jstatic_mostUsedTotal))) (AllBinaryMediaManager.jstatic_THIS) "createPlayer" l_e)
                (cl-return-from jreturn (NoPlayer.jstatic_NO_PLAYER)))) (t (signal (car jcaught) (cdr jcaught)))))))
            (progn
            (cl-return-from jreturn (NoPlayer.jstatic_NO_PLAYER)))))))

    
(defun AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (l_stream l_type)
  (let ()
    (cl-block jreturn
        (JR.throw (MediaException.jnew_1 "No Input Stream Player")))))

    
(defun AllBinaryMediaManager.jm_playTone_3 (l_frequency l_time l_volume)
  (let ()
    (cl-block jreturn
        (JR.throw (MediaException.jnew_1 "No Tone Player")))))

    
(defun AllBinaryMediaManager.jm_isInitialized_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "AllBinaryMediaManager" "org.allbinary.media.audio")

